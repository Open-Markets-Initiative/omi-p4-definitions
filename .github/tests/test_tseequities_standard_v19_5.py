# Generated P4 definition tests: p4c compiles the program, bmv2 replays captures through it

import os
import subprocess
import sys
import unittest

sys.path.insert(0, ".github/tests")

import payloads
import switch

PROGRAM = "jpx/tseequities/standard/tseequities_standard_v19_5.p4"
JSON = os.path.join(os.environ.get("RUNNER_TEMP", "/tmp"), "tseequities_standard_v19_5.json")
P4C = os.environ.get("P4C", "p4c-bm2-ss")


class TseequitiesStandardV195Tests(unittest.TestCase):

    @classmethod
    def setUpClass(cls):
        subprocess.run([P4C, PROGRAM, "-o", JSON], check=True)
        cls.switch = switch.Switch(JSON)
        cls.switch.start()

    @classmethod
    def tearDownClass(cls):
        cls.switch.stop()

    def test_controlmessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/ControlMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_marketordermessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/MarketOrderMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_openhighlowandcurrentpricemessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/OpenHighLowAndCurrentPriceMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_overundermessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/OverUnderMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_quote10message(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote10Message.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_quote1message(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote1Message.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_quote2message(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote2Message.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_quote3message(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote3Message.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_quote4message(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote4Message.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_quote5message(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote5Message.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_quote6message(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote6Message.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_quote7message(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote7Message.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_quote8message(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote8Message.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_quote9message(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote9Message.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_statusinformationmessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/StatusInformationMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_tradingvolumemessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/TradingVolumeMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_turnovermessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/TurnoverMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_updatenomessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/UpdateNoMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_vwapmessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/VwapMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")


if __name__ == "__main__":
    unittest.main()
