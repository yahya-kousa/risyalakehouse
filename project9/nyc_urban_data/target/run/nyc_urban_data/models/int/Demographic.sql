
  
    

    create or replace table `risyalakehouse`.`dbt_nyc_urban_data_int`.`Demographic`
      
    
    

    
    OPTIONS()
    as (
      WITH metrics_count AS (
    SELECT
        geo_id,
        geo_type,
        metric_code,
        population_count,
        _data_source
    FROM `risyalakehouse`.`dbt_nyc_urban_data_stg`.`demographics`
    UNPIVOT(population_count FOR metric_code IN (
        pop, HMex, HCA, HCACstRcn, HCAGutmln, HCAHndrn, HCANcrgn, HCAPnmn, HCASlvdrn, HSA, HSAArgntn, HSABlvn, HSAChln, HSAClmbn, HSAEcudrn, HSAPrguyn, HSAPrvn, HSAUrgyn, HSAVnzuln, HCH, HCHCuban, HCHDmncn, HCHPrtRcn, HOth, HOthSpnrd, HOthSpnsh, HOthSpnAm, HOthGrfna, WEur, WEurAlbn, WEurArmn, WEurAstrn, WEurAzrbjn, WEurBlrsn, WEurBlgn, WEurBsHrz, WEurBrtsh, WEurBlgrn, WEurCrtn, WEurCyprt, WEurCzch, WEurDnsh, WEurDtch, WEurEnglsh, WEurEstn, WEurFnnsh, WEurFrnch, WEurGrgn, WEurGrmn, WEurGrk, WEurHngrn, WEurIrsh, WEurItln, WEurKsvn, WEurLtvn, WEurLthn, WEurMcdn, WEurMlts, WEurMldvn, WEurMntgrn, WEurNrwgn, WEurPlsh, WEurPrtgs, WEurRmn, WEurRsn, WEurScndvn, WEurStIrsh, WEurSctsh, WEurSrbn, WEurSlvc, WEurSlvk, WEurSlvn, WEurSwdsh, WEurSwiss, WEurTrksh, WEurUrkrn, WEurWlsh, WMENA, WMENAAlgrn, WMENAArab, WMENAEgptn, WMENAIrn, WMENAIrq, WMENAIsrl, WMENAJrdn, WMENALbns, WMENAMrcn, WMENAPlstn, WMENASyrn, WMENATnsn, WMENAYmn, WOth, WOthAstrln, WOthCndn, WOthFrCndn, WOthNZlndr, BAfrAm, BSSAf, BSSAfBrknb, BSSAfCmrn, BSSAfCngls, BSSAfEthpn, BSSAfGmbn, BSSAfGhn, BSSAfGnn, BSSAfIvrn, BSSAfKnyn, BSSAfLbrn, BSSAfMln, BSSAfNgrn, BSSAfSngls, BSSAfSrLn, BSSAfSAfr, BSSAfSdns, BSSAfTgls, BCrb, BCrbAntBrb, BCrbBhmn, BCrbBrbdn, BCrbDmncIs, BCrbGrndn, BCrbHtn, BCrbJmcn, BCrbKtnNev, BCrbStLuc, BCrbTrTob, BCrbUSVgIs, BCrbVncntn, BCrbWind, BOth, AIANAlkNtv, AIANAIn, AIANAInBfT, AIANAInChr, AIANCnAmIn, AIANMxIn, AIANMxInAz, AIANSAI, AIANSAIEcI, AIANSAIGy, AIANSAIInc, AIANCrb, AIANCrbTno, AIANMsIn, AIANMsInMy, AEA, AEAChnsNoT, AEAJpns, AEAKrn, AEATwns, ACA, ACAAfghan, ACAKazakh, ACAKyrgyz, ACATajik, ACAUzbek, ASA, ASAAsnInd, ASABngldsh, ASANpls, ASAPkstn, ASASikh, ASASrLnkn, ASEA, ASEABrms, ASEACmbdn, ASEAFlpn, ASEAIndnsn, ASEAMlysn, ASEASngprn, ASEAThai, ASEAVtnms, AOth, NHPIPly, NHPIPlyNH, NHPIPlySmn, NHPIMc, NHPIMcChmr, SORBlzn, SORBrzln, SORGuyans
    ))
),
metrics_percent AS (
    SELECT
        geo_id,
        geo_type,
        REGEXP_REPLACE(percent_code, r'(_p|P)$', '') AS metric_code,
        population_percent
    FROM `risyalakehouse`.`dbt_nyc_urban_data_stg`.`demographics`
    UNPIVOT(population_percent FOR percent_code IN (
        pop_p, HMexP, HCAP, HCACstRcnP, HCAGutmlnP, HCAHndrnP, HCANcrgnP, HCAPnmnP, HCASlvdrnP, HSAP, HSAArgntnP, HSABlvnP, HSAChlnP, HSAClmbnP, HSAEcudrnP, HSAPrguynP, HSAPrvnP, HSAUrgynP, HSAVnzulnP, HCHP, HCHCubanP, HCHDmncnP, HCHPrtRcnP, HOthP, HOthSpnrdP, HOthSpnshP, HOthSpnAmP, HOthGrfnaP, WEurP, WEurAlbnP, WEurArmnP, WEurAstrnP, WEurAzrbjnP, WEurBlrsnP, WEurBlgnP, WEurBsHrzP, WEurBrtshP, WEurBlgrnP, WEurCrtnP, WEurCyprtP, WEurCzchP, WEurDnshP, WEurDtchP, WEurEnglshP, WEurEstnP, WEurFnnshP, WEurFrnchP, WEurGrgnP, WEurGrmnP, WEurGrkP, WEurHngrnP, WEurIrshP, WEurItlnP, WEurKsvnP, WEurLtvnP, WEurLthnP, WEurMcdnP, WEurMltsP, WEurMldvnP, WEurMntgrnP, WEurNrwgnP, WEurPlshP, WEurPrtgsP, WEurRmnP, WEurRsnP, WEurScndvnP, WEurStIrshP, WEurSctshP, WEurSrbnP, WEurSlvcP, WEurSlvkP, WEurSlvnP, WEurSwdshP, WEurSwissP, WEurTrkshP, WEurUrkrnP, WEurWlshP, WMENAP, WMENAAlgrnP, WMENAArabP, WMENAEgptnP, WMENAIrnP, WMENAIrqP, WMENAIsrlP, WMENAJrdnP, WMENALbnsP, WMENAMrcnP, WMENAPlstnP, WMENASyrnP, WMENATnsnP, WMENAYmnP, WOthP, WOthAstrlnP, WOthCndnP, WOthFrCndnP, WOthNZlndrP, BAfrAmP, BSSAfP, BSSAfBrknbP, BSSAfCmrnP, BSSAfCnglsP, BSSAfEthpnP, BSSAfGmbnP, BSSAfGhnP, BSSAfGnnP, BSSAfIvrnP, BSSAfKnynP, BSSAfLbrnP, BSSAfMlnP, BSSAfNgrnP, BSSAfSnglsP, BSSAfSrLnP, BSSAfSAfrP, BSSAfSdnsP, BSSAfTglsP, BCrbP, BCrbAntBrbP, BCrbBhmnP, BCrbBrbdnP, BCrbDmncIsP, BCrbGrndnP, BCrbHtnP, BCrbJmcnP, BCrbKtnNevP, BCrbStLucP, BCrbTrTobP, BCrbUSVgIsP, BCrbVncntnP, BCrbWindP, BOthP, AIANAlkNtvP, AIANAInP, AIANAInBfTP, AIANAInChrP, AIANCnAmInP, AIANMxInP, AIANMxInAzP, AIANSAIP, AIANSAIEcIP, AIANSAIGyP, AIANSAIIncP, AIANCrbP, AIANCrbTnoP, AIANMsInP, AIANMsInMyP, AEAP, AEAChnsNoTP, AEAJpnsP, AEAKrnP, AEATwnsP, ACAP, ACAAfghanP, ACAKazakhP, ACAKyrgyzP, ACATajikP, ACAUzbekP, ASAP, ASAAsnIndP, ASABngldshP, ASANplsP, ASAPkstnP, ASASikhP, ASASrLnknP, ASEAP, ASEABrmsP, ASEACmbdnP, ASEAFlpnP, ASEAIndnsnP, ASEAMlysnP, ASEASngprnP, ASEAThaiP, ASEAVtnmsP, AOthP, NHPIPlyP, NHPIPlyNHP, NHPIPlySmnP, NHPIMcP, NHPIMcChmrP, SORBlznP, SORBrzlnP, SORGuyansP
    ))
)

SELECT
    mc.geo_id,
    mc.geo_type,
    mc.metric_code,
    mc.population_count,
    mp.population_percent,
    mc._data_source,
    CURRENT_TIMESTAMP() AS _load_time
FROM metrics_count mc
JOIN metrics_percent mp
  ON mc.geo_id = mp.geo_id
 AND mc.geo_type = mp.geo_type
 AND mc.metric_code = mp.metric_code
    );
  