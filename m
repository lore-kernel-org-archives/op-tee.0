Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81BD5606A32F
	for <op-tee@archiver.kernel.org>; Thu,  3 Dec 2026 08:34:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dpFA7/2v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XoQUsUFx
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id D8E6345528
	for <op-tee@archiver.kernel.org>; Thu,  3 Dec 2026 08:34:57 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dpFA7/2v;
	dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XoQUsUFx;
	dkim-atps=neutral
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 6FFA844F32
	for <op-tee@lists.trustedfirmware.org>; Thu,  3 Dec 2026 08:34:53 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36keuS1388744
	for <op-tee@lists.trustedfirmware.org>; Thu, 3 Dec 2026 08:34:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:message-id:mime-version:subject:to; s=
	qcppdkim1; bh=BnRyxsfFhzXmeVPutvzCy9tCwti0Zd2q8qhYe1bGr0E=; b=dp
	FA7/2vUX5cprw2l/UH3JX45UHXlPlY0DsWZF5cdeatu46j/+WUMY7uhhWyi9dqnh
	Wzd9UygKos7zlP1g8AqHPzzibzTLZizmEaFCx1y+pxBrH13S71Dt+6spQGOOkCvG
	vew+3Fvn/g/BJD0LbkGszNnlpNb4XbxPaU/Z5lF7KrwozjO3VGPF0QwRG82mwJgI
	P1GOKh+v7+28dH+Hm0VHPdnGOWAdZQzsRJcYgHCzEKScM/WYZAy09qKh9GA2U7hT
	FU8gheh+ffCvlfYP+TUBeY5kX6TUn2NtJ/VOLuTCnJ2zHDYdV7AjnpoQtZAYIero
	Dum3/x+3iubkVsok7Ulw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f28dtn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <op-tee@lists.trustedfirmware.org>; Thu, 03 Dec 2026 08:34:52 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a75bc3bf3so47838385a.0
        for <op-tee@lists.trustedfirmware.org>; Thu, 03 Dec 2026 00:34:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796286891; x=1796891691; darn=lists.trustedfirmware.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BnRyxsfFhzXmeVPutvzCy9tCwti0Zd2q8qhYe1bGr0E=;
        b=XoQUsUFx7gutJQ+2JozMDvhJDtJii+s8CmGF5wP0gjSX+GSmk/ht71SPCMPp1Oe+6W
         yqfC7eV5BsHsTjlNN4mwlBmgvtmNigwGcl3B3GU47AhGiOX4pbeu0I9+6DEqDuWSw+a3
         vkrSXqeVjaMoPPW1amZWoawdf+hWkASNGWC7/j13AQCASuBZApI+hSftn6UCeb4xOF4+
         aVbRQKi/9ivouBrmqn5uvMp6tjT8h6nZiwBiUfCVPcIjBWnq9Px5+9KkNOlZLT5mNklW
         y5ddw3l3HeAGHDfunoGYueMLc+P9jjn5rbbM/1P0iv5+4UedRqV+2ApvEYSygvuPyhhM
         TMUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796286891; x=1796891691;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BnRyxsfFhzXmeVPutvzCy9tCwti0Zd2q8qhYe1bGr0E=;
        b=fH0ggSYOAXLp3N5HYqTTv1uwY9kIuMVuujhhOx0GyO3fQkNgknMUC7kp3AxlON7lHb
         /HwRN7X3zTxp1KDJFpazPt2Ek/DSU2ZkkDfx0JbYKXtlF7g31kOgKEwZoZhm6ag+578E
         BxiOEADPclMCK0i47yuRIC5tF8kBa60zm7XGwxRPEjDd+s0dPsvh4ktdUG3+WfUCsxqS
         qstB6Qx35rJxorLmWcr/uoFdhmFHIB4UUOkjskOX6YWQ4DVG3eGI4VjKL7phsa4i6wU1
         SKV7PD+05npERf3dWB7eb7RWHyBnJhlH877wv65f/wHgUtjrDeIIWG+6V4bjS8bhfMCg
         RQyQ==
X-Forwarded-Encrypted: i=1; AL+hErGZpV3/qSV33+6MGgVHQSxSvvWx3sVCfHrlucO+qUNGidwckOKynT4lccO1sk5XvD+Ygfbv/Kk=@lists.trustedfirmware.org
X-Gm-Message-State: APuU4Z+fnf0/vw8yIT5ktO9g7d9FPA2jnugbYaGQO81kSgqXX69PPIFL
	UuKk3q/3V/O8VRwN04/XCJjsogq59nXqqWF8pkKSBPFs0FMO5qvcQDuQyaU5V0CAFPTr6LPhaLu
	7rHPoH57Pfzb7E9if91oVESp2oyDqJ2YcV2SPAeu5iX+6xvo/vwQFuFsEBV4yaDU4G2TI5s46
X-Gm-Gg: AZFdTZdp1dLC883DQzqn14GvjhiH4aYplK4YHCAwbqRHxWpzpbSh26+Wqyi7JNNuBBO
	kUOnzWyDRqpCgt7h188abs31mlpu6xH3poRNBuNqBJ7A/BK4UVa2xuycmQMI6LrYb38TSfuhlp0
	+nsPkHy+eAijXo8Ak1Kl+WDBbaBpMDPIfhDP9y17ed8mxReltbpxdRxSoGVuzYiU/MN2pRjTAxc
	Pe5nMm6dPekS1qok9muzRWw8xvFR/cViAvLVGevpVm3DlBnc3qCndnlNQd3C53LLbRiaGUoO354
	AJkcPe9WtfTmNf2GiBCM4DcuDx7PFqWhqcKfOtSFc6hquKMO5CUhRNAMvrvYcvsalL5ObJf5jil
	xg9EftLiHmd6mbdAl1nunVQU/f8a6h2K07yMwN2mPYQqsBrlaS2J7SB3hcGJp+n5aBvrK13a7pu
	KsunSVKomEGUxemAMnn+xWxLFB2XOgNxG0BLCmrNiDi+lc2SyfOTmEcNnzoM3/lx9iEVLEc3SGJ
	wU=
X-Received: by 2002:a05:620a:444b:b0:93e:d364:c9ee with SMTP id af79cd13be357-949bab431f1mr7420676685a.74.1796286891067;
        Thu, 03 Dec 2026 00:34:51 -0800 (PST)
X-Received: by 2002:a05:620a:444b:b0:93e:d364:c9ee with SMTP id af79cd13be357-949bab431f1mr7420674585a.74.1796286890640;
        Thu, 03 Dec 2026 00:34:50 -0800 (PST)
Received: from rayden (h-79-136-84-34.A175.priv.bahnhof.se. [79.136.84.34])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc71524f7esm1263573a12.26.2026.12.03.00.34.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:34:49 -0800 (PST)
Date: Thu, 3 Dec 2026 09:34:47 +0100
From: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
To: arm@kernel.org, soc@kernel.org
Subject: [GIT PULL] TEE fix4 for v7.4
Message-ID: <20261203083447.GA135282@rayden>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzMyBTYWx0ZWRfX2o7Z8dPDkEEb
 2jV8lPN/Gw5bMyu3dhIaagIG/4ZVbW/ZYm9TPiRsWlxCcMq7nnIEZLww3srF74gK2M1VFditXv1
 kKwHz4fgRpRcIXRzVUrudrJAwT47phy/AC+r7wS6AE+tEvVrRl86Qe5OWeQlA2/2hREN8KmjZ/B
 O4SO6lpksY/A3H3/pVYPDvQ+39N0oG+cdho8mDqZJnhtN/WgfG9ueHwSwbqrEDiQSy7770j5gLD
 DqXl3EmG3Ep/MmS+TTPZiQybsxLOnUjm8qh4zKnjokBll5JMVnxjeUoJ2bZT4BzuXr1ybw2yDbX
 vs8FOgAyd7arEgPxuzMd2+D2s0m7R41uTYWNALZ8x6mRYaDP5UPBM6xYX3I9G9GL0G50HdN5aJs
 2LVGaNBiFrlJyR2b5SctCxm97oKJatthEMkRBtE9svk4JWn361LhrTbBd5eBaqSQqtIIGUhEXoO
 UGU2ZIg1BeBtM61171Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzMyBTYWx0ZWRfX1EWtHZG79C7o
 kEkTo6fcSfNqH1Sixt/M/CV/xvn7zc9Vtyx2NC7xeTCsg9Ffuftp6YblmwgIu0IBgUTnBJ44rT9
 TRa1IGSOcP2+ukT6dLGHxte5H8uPvbk=
X-Proofpoint-ORIG-GUID: 8QsUJn3Zvd7bnZ1Fq_mYYbYm4Ac0lK6z
X-Proofpoint-GUID: 8QsUJn3Zvd7bnZ1Fq_mYYbYm4Ac0lK6z
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b1129ac cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=dMv3lA6PLLkT9/uWe4YCGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=KyRjHmHKXXPnJxnbqygA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030033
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
X-Rspamd-Queue-Id: 6FFA844F32
X-Spamd-Bar: -----
Message-ID-Hash: XRVU7TZ42RDAJJTIJAWQJZQ6WBJ4QYDW
X-Message-ID-Hash: XRVU7TZ42RDAJJTIJAWQJZQ6WBJ4QYDW
X-MailFrom: jens.wiklander@oss.qualcomm.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: linux-kernel@vger.kernel.org, op-tee@lists.trustedfirmware.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/XRVU7TZ42RDAJJTIJAWQJZQ6WBJ4QYDW/>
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

Please pull this small protected DMA memory fix for the TEE subsystem.
This has only been in linux-next for a couple of days.

Thanks,
Jens

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/jenswi/linux-tee.git tags/tee-fix4-for-v7.4

for you to fetch changes up to 6a03553ffeb58e618b8938b11f59b8c8729f278c:

  tee: shm: sync DMA memory for the device before it is lent (2026-12-01 14:25:17 +0100)

----------------------------------------------------------------
TEE: sync DMA memory for the device before it is lent

----------------------------------------------------------------
Tyler Baker (1):
      tee: shm: sync DMA memory for the device before it is lent

 drivers/tee/tee_shm.c | 3 +++
 1 file changed, 3 insertions(+)
