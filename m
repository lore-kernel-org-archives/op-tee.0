Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4196D606A322
	for <op-tee@archiver.kernel.org>; Thu,  3 Dec 2026 07:51:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Udns86bP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bRvb0cM9
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 97122456EC
	for <op-tee@archiver.kernel.org>; Thu,  3 Dec 2026 07:51:18 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Udns86bP;
	dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bRvb0cM9;
	dkim-atps=neutral
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 3DCC04509C
	for <op-tee@lists.trustedfirmware.org>; Thu,  3 Dec 2026 07:51:14 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36jnqc3478726
	for <op-tee@lists.trustedfirmware.org>; Thu, 3 Dec 2026 07:51:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:message-id:mime-version:subject:to; s=
	qcppdkim1; bh=MK71kKctT9vcPX67FUGFnIn3sPvOikE/3hduCgDfV4Q=; b=Ud
	ns86bPOKg7/bJd3LVQNHjjsYXEjssdGY7BA87A+Szj2UOd4j+YxzxgZpIK0zJ53K
	nQhqpyUMuLV3AjNb6+HeGDtS2JDxyaS8lmtX7jQwh6R0wZi8isriJzGsfkDcOp/C
	UOpKnP7ajZp/RpOxvbm1ASn9v3175GUchDdA90TQVHU3P0z7z5TeYrVHWIT5UMJR
	e+O7WXGsFZQ75EPkCTZWZxYsPrz9tbdowzFu6rPh9mSn9eMSX2ezKI/vWYVJUtBv
	T8v7gc/Ryd5gosp4Ehbc0X77OvErAm4KCN4DmwpkuGJmvPebJxLYhiLZZLYAgd06
	hbCE6fBQyKuuZuf+LrQA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395ga31-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <op-tee@lists.trustedfirmware.org>; Thu, 03 Dec 2026 07:51:12 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f3969a2a7so1968160685a.2
        for <op-tee@lists.trustedfirmware.org>; Wed, 02 Dec 2026 23:51:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796284272; x=1796889072; darn=lists.trustedfirmware.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MK71kKctT9vcPX67FUGFnIn3sPvOikE/3hduCgDfV4Q=;
        b=bRvb0cM9ChEo1ZZ6k1Dde2+x5XgS4RQKK+upB4BsA37+bLhUtYLfqRoM9nTJex4a+8
         0t5xrY5e+y+lWDlTpTUXUTiVHIFQMbukZ5xnLbZZxAHZUKLNLdbUVIPlMjJTK1xe5oPo
         vz/4rJUsAMWXT3F7LL5MfzBwKEw5ottykimeJUVqzutNgEfv/raGoH+fDATQl2E/wMWo
         GWhhzqco880q8Rn6pKB0KN999VoNAiXX1dOqYpOnmfVAGU27UjiVXIOeiSMkfb8ZaS2o
         bJmqAMM/jBejWIxAxZBI1vBgUuHkbKu7C31eBOGfR5fc6o2uAXRRoB339wwK96ac3PXu
         RfBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284272; x=1796889072;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MK71kKctT9vcPX67FUGFnIn3sPvOikE/3hduCgDfV4Q=;
        b=LBruvhKVgt6ncWpUd8tr48jMaiLISAr9ZA3+JdPG+++KDx3Qew12tv+vssg+xCo6Hb
         tJU+okaUaC0x/jLSZOVvC3IkADffIctj0KwyVldCnSRKCACtOzGgwktOcTN89t2XCZVV
         bAqRgOhUHSiLDRyugN4d+5BLSYK8mTYS9+VyKjsNM0OhJSmuoGkxfENVwIUMxgB5xIL1
         gJQYz9Ld9tCsxl7gQ8Qsje8nIlT98aGxeSgxppriFOzdf3gi9N3Zq5FchDzQInWmznjV
         YU39tCCgOOaIK0rt/3c/n003cEh61K+h+pALYLRL9F9pOio0CDyHCu/SaT8D5j8vw9M0
         kIeg==
X-Forwarded-Encrypted: i=1; AL+hErFMi0xHRqxVqgBD54Ebvjj49c5NWToJ0tfyP7XinEn6iZzVR7YFpSBN058aywNT/eXsMzyxSq8=@lists.trustedfirmware.org
X-Gm-Message-State: APuU4Z9jUL7NFweMvyEBo7kUklmYjW/2VlqOBU6dY6c5gq3AqZ8A7NEv
	kgLbKxyu+MBAvNeTgUVZl8BMau88Z9Dv/FWPNn/d2GDqMMgPrXT+eF1l5ehPBQ6kF7FJTd8KC6s
	yo34CciXVK26tIEjTjzLkFM7Km3Ux2fdJVcgflw9wy1ORsIvdIKrNE7JU1yxQDw/+GYU0AMfy
X-Gm-Gg: AZFdTZeyL8cQIxSQA2h6k+ZLTAMIMh6iYqXbV1Lq1JgQhYQLBu2k9q+0aTu2cuqnEsh
	9GTMiwQTxHgOtvKRu/XRMyHGLckF5pu1GT2DCKY1lGPTIG3UDh+m31BtsEXKDH2SLt4a33pLkCX
	0DOJh+Dz8UOQmKaTBevSsXgoAYBwaBD3ls2Mx65w8ASmqyvVugvAzGCbYbqju2DmV+pKOCEjKzC
	UH6/K/AIwCCco8FEPcwUriWhjD1GSNaa79ZIToAP8J6ixyM9xhQIKHJ0iNZoKfkrB50F4gSQKYa
	xmJygpbK66K2ZJO/XN5XyPL5P4uOHBidPeco4JQ+rzcga1yZX4F5sEVBVuITm9sVVC+19xi3V9a
	CsMqC334rc5VtYc/V+mwT3Vq+OoQR/SPjTQsHZyJinUUpDx/wNu/NB8ml8yOrxdU6zMzBqX3uG1
	VsP0ZVIYPRJkKca8Uk6QCT0YgtA8MyVdcwPJt1gtN4ditp37ZKp+BGZiyB3nXizyymNRhKzaTk2
	Zc=
X-Received: by 2002:a05:620a:4625:b0:93e:c12c:43fa with SMTP id af79cd13be357-949bab78b0bmr7814446185a.71.1796284271714;
        Wed, 02 Dec 2026 23:51:11 -0800 (PST)
X-Received: by 2002:a05:620a:4625:b0:93e:c12c:43fa with SMTP id af79cd13be357-949bab78b0bmr7814442785a.71.1796284271169;
        Wed, 02 Dec 2026 23:51:11 -0800 (PST)
Received: from rayden (h-79-136-84-34.A175.priv.bahnhof.se. [79.136.84.34])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea8063sm1419723766b.45.2026.12.02.23.51.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:51:10 -0800 (PST)
Date: Thu, 3 Dec 2026 08:51:08 +0100
From: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
To: arm@kernel.org, soc@kernel.org
Subject: [GIT PULL] TEE fix2 for v7.4
Message-ID: <20261203075108.GA132277@rayden>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b111f70 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=dMv3lA6PLLkT9/uWe4YCGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=KyRjHmHKXXPnJxnbqygA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzMSBTYWx0ZWRfX/t/+oCv0Db6O
 KXEm0pUm3EPjKykVEGX4B8mrUU6h11weEVLbpIOC3L/9rkVFoz972SdNjBvYeL6YEoKfnTGxWGz
 TWuEBBvF0NXFtRkMwztBoFYj2exnqSzSEiyOVaQLyk+yi95SWoWOslNZLIWK0zG4JgGqEL6ikB9
 jMkfZ+hdNTxCO/F7Mo9buB14Cus4EuRjsJOiU5T0kwl3LlndrbuYXZIute1KAGgy1bwrxTASmM5
 Bzx1iPnn5pgIshAxQ/2dOq5Mln5nmtvv1LOL+jAM8goSiqv4hlF4Rf1Mdc5wiDTHJB2LoYxoEed
 QTWFG82sbDsQzBS3tYUXpNMa6uMRTvMxX3EFwHB5vdnmvmiZRlfW0FAucCuCgJ9wDJwJdQDd6ui
 0GQyzPQEB8LJqrxt+Qy3c14wwVUvPNgAQas2+eByzCTF5lZu+4ReSVXWm6bZktSsEAVt7CTCBpv
 itUG5Dndk0LH95BGAww==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzMSBTYWx0ZWRfX/OsNt8pG5wlY
 rmgbnYrJdW8ZFPJrt00QjkhdJ4HkG0iIMJfSoZRpNEtTYKy1iE+OD2nSSCgMx7HpGcyC/SD7u7J
 jk2GiXZe+PlmZweNAssS032yaDlyV2E=
X-Proofpoint-ORIG-GUID: PEE_2mJQVfBUPgMlWhUM9AQiI6CXanXx
X-Proofpoint-GUID: PEE_2mJQVfBUPgMlWhUM9AQiI6CXanXx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030031
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-5.60 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[qualcomm.com:dkim];
	DMARC_POLICY_ALLOW(-0.50)[oss.qualcomm.com,none];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[qualcomm.com:s=qcppdkim1,oss.qualcomm.com:s=google];
	R_SPF_ALLOW(-0.20)[+ip4:205.220.168.131];
	RCVD_IN_DNSWL_LOW(-0.10)[205.220.168.131:from];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_IN_DNSWL_NONE(0.00)[209.85.222.197:received];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ASN(0.00)[asn:26211, ipnet:205.220.168.0/24, country:US];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	MISSING_XM_UA(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_COUNT_THREE(0.00)[4];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_THREE(0.00)[4];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	DKIM_TRACE(0.00)[qualcomm.com:+,oss.qualcomm.com:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 3DCC04509C
X-Spamd-Bar: -----
Message-ID-Hash: DU4EQEV6IO6Q6EXEBRJTJEMHIXH4OEJO
X-Message-ID-Hash: DU4EQEV6IO6Q6EXEBRJTJEMHIXH4OEJO
X-MailFrom: jens.wiklander@oss.qualcomm.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: linux-kernel@vger.kernel.org, op-tee@lists.trustedfirmware.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/DU4EQEV6IO6Q6EXEBRJTJEMHIXH4OEJO/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello soc maintainers,

Please pull this small fix for the TEE subsystem.

Thanks,
Jens

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/jenswi/linux-tee.git tags/tee-fix2-for-v7.4

for you to fetch changes up to e4284bb8eb05d78cd1d79f618bd4c931d9ad33d5:

  tee: shm: don't warn on an oversized page array in register_shm_helper() (2026-11-05 13:41:58 +0100)

----------------------------------------------------------------
TEE: don't warn on an oversized page array in register_shm_helper()

----------------------------------------------------------------
Georgiy Osokin (1):
      tee: shm: don't warn on an oversized page array in register_shm_helper()

 drivers/tee/tee_shm.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
