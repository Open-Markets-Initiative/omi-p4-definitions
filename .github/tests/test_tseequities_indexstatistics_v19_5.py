# Generated P4 definition tests: p4c compiles the program, bmv2 replays captures through it

import os
import subprocess
import sys
import unittest

sys.path.insert(0, ".github/tests")

import payloads
import switch

PROGRAM = "jpx/tseequities/indexstatistics/tseequities_indexstatistics_v19_5.p4"
JSON = os.path.join(os.environ.get("RUNNER_TEMP", "/tmp"), "tseequities_indexstatistics_v19_5.json")
P4C = os.environ.get("P4C", "p4c-bm2-ss")


class TseequitiesIndexstatisticsV195Tests(unittest.TestCase):

    @classmethod
    def setUpClass(cls):
        subprocess.run([P4C, PROGRAM, "-o", JSON], check=True)
        cls.switch = switch.Switch(JSON)
        cls.switch.start()

    @classmethod
    def tearDownClass(cls):
        cls.switch.stop()

    def test_controlmessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/ControlMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_estimatedtotaltradingvolumemessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/EstimatedTotalTradingVolumeMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_estimatedtotalturnovermessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/EstimatedTotalTurnoverMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_indexopenhighlowandclosingpricesmessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/IndexOpenHighLowAndClosingPricesMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_japaneseyencbindicatormessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/JapaneseYenCbIndicatorMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_marketvaluemessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/MarketValueMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_numberofgainersdeclinersmessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/NumberOfGainersDeclinersMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_rankingbynetchangeratemessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/RankingByNetChangeRateMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_rankingbytradingvolumemessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/RankingByTradingVolumeMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_rankingbyturnovermessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/RankingByTurnoverMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_simplestockpriceaveragebyindustrymessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/SimpleStockPriceAverageByIndustryMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_simplestockpriceaveragemessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/SimpleStockPriceAverageMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_simpleyieldmessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/SimpleYieldMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_vwapbymarketmessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/VwapByMarketMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_weightedstockpriceaveragemessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/WeightedStockPriceAverageMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")

    def test_weightedyieldmessage(self):
        for payload in payloads.of("omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/WeightedYieldMessage.pcap"):
            self.assertTrue(self.switch.accepts(payload), "bmv2 parser rejected a captured packet")


if __name__ == "__main__":
    unittest.main()
