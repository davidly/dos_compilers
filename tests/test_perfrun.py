"""8087 selection, command routing, timed-result validation, and isolated dependencies."""
import importlib.util
from pathlib import Path
import tempfile
import types
import unittest
from unittest import mock

ROOT = Path(__file__).resolve().parents[1]
spec = importlib.util.spec_from_file_location('perfrun', ROOT/'perfrun.py')
m = importlib.util.module_from_spec(spec)
spec.loader.exec_module(m)
GOOD = b'summ is : 465880.000000\n8086 cycles: 477,001\n'


class PerfrunTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        self.work = self.root/'work'
        (self.work/'results').mkdir(parents=True)
        self.runner = m.Runner(types.SimpleNamespace(timeout=5), str(self.root), str(self.work), '/emulator/ntvdm')
        self.row = m.Row(0, 'compiler|distribution|.|mm,ttt|m|last|10|prog|-')

    def bench(self, output=GOOD, bench='mm87'):
        with mock.patch.object(m, 'run_proc', return_value=output) as run:
            result = self.runner.run_bench(self.row, bench, str(self.root), [], {})
            return result, run.call_args.args[0]

    def test_discover_compiler_and_interpreter_support(self):
        for windows in (False, True):
            with mock.patch.object(m, 'IS_WINDOWS', windows):
                rows = m.parse_table(str(ROOT))
            self.assertEqual(sum('mm87' in r.benches for r in rows), 59)
            artek = [r for r in rows if r.folder == 'Artek Ada v125']
            self.assertNotIn('mm87', artek[0].benches)
            self.assertIn('mm87', artek[1].benches)
            self.assertEqual(sum('mm87' in r.benches for r in rows if r.script == 'mi'), 3)
            for folder in ('Logitech Modula-2 v1', 'Intel PLM-83 v2.7', 'Microsoft COBOL v45'):
                row = next(r for r in rows if r.folder == folder)
                self.assertNotIn('mm', row.benches)
                self.assertIn('mm87', row.benches)
            self.assertNotIn('mm87', rows[0].benches)

    def test_mf_builds_mm_and_uses_total_cycles(self):
        with mock.patch.object(m, 'IS_WINDOWS', False):
            result, argv = self.bench()
        self.assertEqual((result, argv), ('100', ['bash', 'mf.sh', 'mm']))
        with mock.patch.object(m, 'IS_WINDOWS', True):
            self.assertEqual(self.bench()[1], ['cmd', '/d', '/c', '.\\mf.bat', 'mm'])

    def test_software_mm_still_uses_m_script(self):
        with mock.patch.object(m, 'IS_WINDOWS', False):
            self.assertEqual(self.bench(bench='mm'), ('100', ['bash', 'm.sh', 'mm']))

    def test_quickbasic_interpreters_enable_8087(self):
        self.row.script = 'mi'
        for folder, program in m.QB_INTERPRETERS.items():
            self.row.folder = folder
            for windows in (False, True):
                with mock.patch.object(m, 'IS_WINDOWS', windows):
                    result, argv = self.bench()
                self.assertEqual(result, '100')
                self.assertEqual(argv, ['/emulator/ntvdm'] + ([] if windows else ['-u']) +
                                 ['-87', '-r:.', '-c', '-p', program, '/RUN', 'MM.BAS'])

    def test_mf_times_last_run_even_for_artek_interpreter(self):
        self.row.timing = 'first'
        out = b'8086 cycles: 4,770\n' + GOOD
        self.assertEqual(self.bench(out)[0], '100')
        # A correct compiler/interpreter result must not mask a bad final run.
        self.assertEqual(self.bench(GOOD + b'wrong sum\n8086 cycles: 954,000\n')[0], 'FAIL')

    def test_missing_cycles_and_wrong_sum_fail(self):
        for out in (b'summ is : 465880\n', b'summ is : 123\n8086 cycles: 477,000\n'):
            self.assertEqual(self.bench(out)[0], 'FAIL')

    def test_echoed_expected_sum_does_not_count(self):
        source = b'printf("summ is : 465880 -- expected result only");'
        (self.root/'MM.C').write_bytes(source)
        self.assertEqual(self.bench(source + b'\n8086 cycles: 477,000\n')[0], 'FAIL')

    def test_borrowed_files_stay_in_private_row_workspace(self):
        self.row.folder = 'DeSmet C88 v31b'
        self.row.benches = ['mm87']
        (self.root/self.row.folder).mkdir()
        original = self.root/'Microsoft C v3/LINK.EXE'
        original.parent.mkdir()
        original.write_bytes(b'original linker')

        def run(argv, cwd, env, timeout):
            private = Path(cwd).parent/'Microsoft C v3/LINK.EXE'
            self.assertEqual(private.read_bytes(), b'original linker')
            private.write_bytes(b'changed private copy')
            return GOOD

        with mock.patch.object(m, 'run_proc', side_effect=run):
            self.assertEqual(self.runner.run_entry(self.row)['mm87'], '100')
        self.assertEqual(original.read_bytes(), b'original linker')
        self.assertFalse((self.work/'000').exists())
        self.assertTrue((self.work/'results/000.log').exists())


if __name__ == '__main__':
    unittest.main()
