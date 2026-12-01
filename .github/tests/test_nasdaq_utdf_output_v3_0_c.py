# Generated P4 definition tests: p4c compiles the program, bmv2 replays captures through it

import os
import subprocess
import sys
import unittest

sys.path.insert(0, ".github/tests")

import payloads
import switch

PROGRAM = "nasdaq/utdf/output/nasdaq_utdf_output_v3_0_c.p4"
JSON = os.path.join(os.environ.get("RUNNER_TEMP", "/tmp"), "nasdaq_utdf_output_v3_0_c.json")
P4C = os.environ.get("P4C", "p4c-bm2-ss")


class NasdaqUtdfOutputV30CTests(unittest.TestCase):

    @classmethod
    def setUpClass(cls):
        subprocess.run([P4C, PROGRAM, "-o", JSON], check=True)
        cls.switch = switch.Switch(JSON)
        cls.switch.start()

    @classmethod
    def tearDownClass(cls):
        cls.switch.stop()

    def test_auctioncollarmessage(self):
        for payload in payloads.of("omi-data-packets/Nasdaq/Utdf.Output.Utp.v3.0.c/AuctionCollarMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_crosssrotradingactionmessage(self):
        for payload in payloads.of("omi-data-packets/Nasdaq/Utdf.Output.Utp.v3.0.c/CrossSroTradingActionMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_fractionalasoftrademessage(self):
        for payload in payloads.of("omi-data-packets/Nasdaq/Utdf.Output.Utp.v3.0.c/FractionalAsOfTradeMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_fractionaltradecancelerrormessage(self):
        for payload in payloads.of("omi-data-packets/Nasdaq/Utdf.Output.Utp.v3.0.c/FractionalTradeCancelErrorMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_fractionaltradereportmessagelongformmessage(self):
        for payload in payloads.of("omi-data-packets/Nasdaq/Utdf.Output.Utp.v3.0.c/FractionalTradeReportMessageLongFormMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_fractionaltradereportmessageshortformmessage(self):
        for payload in payloads.of("omi-data-packets/Nasdaq/Utdf.Output.Utp.v3.0.c/FractionalTradeReportMessageShortFormMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_limituplimitdownpricebandmessage(self):
        for payload in payloads.of("omi-data-packets/Nasdaq/Utdf.Output.Utp.v3.0.c/LimitUpLimitDownPriceBandMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_marketsessionopenmessage(self):
        for payload in payloads.of("omi-data-packets/Nasdaq/Utdf.Output.Utp.v3.0.c/MarketSessionOpenMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_regshoshortsalepricetestrestrictedindicatormessage(self):
        for payload in payloads.of("omi-data-packets/Nasdaq/Utdf.Output.Utp.v3.0.c/RegShoShortSalePriceTestRestrictedIndicatorMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")


if __name__ == "__main__":
    unittest.main()
