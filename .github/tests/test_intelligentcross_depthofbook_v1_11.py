# Generated P4 definition tests: p4c compiles the program, bmv2 replays captures through it

import os
import subprocess
import sys
import unittest

sys.path.insert(0, ".github/tests")

import payloads
import switch

PROGRAM = "imperative/depthofbook/intelligentcross_depthofbook_v1_11.p4"
JSON = os.path.join(os.environ.get("RUNNER_TEMP", "/tmp"), "intelligentcross_depthofbook_v1_11.json")
P4C = os.environ.get("P4C", "p4c-bm2-ss")


class IntelligentcrossDepthofbookV111Tests(unittest.TestCase):

    @classmethod
    def setUpClass(cls):
        subprocess.run([P4C, PROGRAM, "-o", JSON], check=True)
        cls.switch = switch.Switch(JSON)
        cls.switch.start()

    @classmethod
    def tearDownClass(cls):
        cls.switch.stop()

    def test_orderexecutedmessage(self):
        for payload in payloads.of("omi-data-packets/Imperative/IntelligentCross.DepthOfBook.Aspen.v1.11/OrderExecutedMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_trademessage(self):
        for payload in payloads.of("omi-data-packets/Imperative/IntelligentCross.DepthOfBook.Aspen.v1.11/TradeMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_marketeventmessage(self):
        for payload in payloads.of("omi-data-packets/Imperative/IntelligentCross.DepthOfBook.Aspen.v1.11/MarketEventMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_neworderaddmessage(self):
        for payload in payloads.of("omi-data-packets/Imperative/IntelligentCross.DepthOfBook.Aspen.v1.11/NewOrderAddMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_ordercancelallmessage(self):
        for payload in payloads.of("omi-data-packets/Imperative/IntelligentCross.DepthOfBook.Aspen.v1.11/OrderCancelAllMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_orderpartialcancelmessage(self):
        for payload in payloads.of("omi-data-packets/Imperative/IntelligentCross.DepthOfBook.Aspen.v1.11/OrderPartialCancelMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_symbolstatemessage(self):
        for payload in payloads.of("omi-data-packets/Imperative/IntelligentCross.DepthOfBook.Aspen.v1.11/SymbolStateMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")


if __name__ == "__main__":
    unittest.main()
