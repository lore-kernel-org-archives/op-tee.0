Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B997D606A680
	for <op-tee@archiver.kernel.org>; Mon, 21 Dec 2026 15:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jjclzvu7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W//Y6CDF
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 2A2CA50350
	for <op-tee@archiver.kernel.org>; Mon, 21 Dec 2026 15:21:04 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jjclzvu7;
	dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W//Y6CDF;
	dkim-atps=neutral
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 1584D4546A
	for <op-tee@lists.trustedfirmware.org>; Mon, 21 Dec 2026 15:20:59 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVCxO4068170
	for <op-tee@lists.trustedfirmware.org>; Mon, 21 Dec 2026 15:20:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=rsgeBkYXw7g6I/gLTnSOGu
	xcfUANaLu3FcU7synhbn0=; b=jjclzvu7MLsZhULYoy/x3wbHnVxFeHFNuuGdSQ
	Qx0hTlbeD4zjPXOZ3auCIJYKu747125maz+vtF9edeqpAr/q2ljEecgI46Ui4X7S
	FzQPMS3n67lta0ER/NdRzQOF+4qJqSsZ/TLbrQBGf07+9vo7R6AGRyt7Qlt4Kow9
	81UeWVg3aPEAPeSQSqTCuzxPWDZ2Zcrt7WronOEdMFElAntEs9BS1A3UEmSuRy1E
	3ZlFPJeslVqK9xsGJcY+FJY6JAfzpcWlIoYueQd+M5+rttarHIiZotfgvaLxiPg1
	CJ7raUxFCOxq8l3PUpCTQbsT0Uj+WzMjPwE1p+TDHKm+e5IA==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6su92-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <op-tee@lists.trustedfirmware.org>; Mon, 21 Dec 2026 15:20:58 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce3ca4adf02so2223011a12.3
        for <op-tee@lists.trustedfirmware.org>; Mon, 21 Dec 2026 07:20:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797866457; x=1798471257; darn=lists.trustedfirmware.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rsgeBkYXw7g6I/gLTnSOGuxcfUANaLu3FcU7synhbn0=;
        b=W//Y6CDFrVOTpsEnuvGZpBpWOwBahyyNegiYBCnIIa7KwBmmmW9jFPaJAxVvociMnU
         gK7r9Ghz9I+fTwfjglDgIKz/z7kloHae2PpFzx2OAfAVOKO506xAhUEvSWkjKLbZFGfa
         YCbJ0fBiEowsn85dmqaNqA+62m6ffebcm4bW9ZOMwjTk04dAjChgBFvFn7mRl98m+CMh
         R4kehHyFQ0XL8N+hBQrhsQzTKNEOhU0xTaqvwpPCkYt8tm+LQUrPRb0U8TtOLVlr9wCn
         AEEBrMJnvIKoGO6DFjT+TQwXXzxytb+C7zt4hJa/GWvYu0SGK2M20Q5L80P0Fid0wx7f
         ky7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866457; x=1798471257;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rsgeBkYXw7g6I/gLTnSOGuxcfUANaLu3FcU7synhbn0=;
        b=1rkuKbb+XI/VjTwL6205pelMs6XA+CqnW/ytqncbjtex5Bp+UhJVXZsTX6bSh5doGn
         9MFORimqCX8Tqcd1FcNKUtj2dYTGiJPA8LmfHWJnTQVSCH1J5s/5MPDx4v/GFP1qtfWa
         J20o37jVnx0uuuMn6AcmQN9+E0L9edmIMmvHBM0FP120EqdG7eCAUD67mSvkQNoBWoRi
         Dvu+CETVRZggscMBiXxedTGcX/CGEG0l1cXK6IdsJRdpivDBeSSeZD76IeEJy6czqbNn
         1DQH+v+RCDHoxcXAmKRCDAvan6a7IpCmHzp08v2obSi5XVD5trB8p6d0LCul/KE+gWWM
         tIFg==
X-Forwarded-Encrypted: i=1; AL+hErFSOwfaKzSnkJbSRjNPhQUXUrG2Rtr6hXY50MBeztxXry4g/SfqKo5j0FArShr8kTAaSeGvTdc=@lists.trustedfirmware.org
X-Gm-Message-State: AB4q+uHsHhPqJ3RoZ3OnGXa51stDpZ3HDQ0lHezzsbNLN1xYAjGKMPjJ
	UhBs2FUWzipp+sujpZlb4uGI9Bk7Bkct5ihhA07LFNf9oBL6q9vAtqUnLTyGDuk0pk6dsH+oX1x
	oyYeiy7qVzaYI8NpWajHhRCDgY7v0UP+fXmXId8GSAQzRKt94GuqDF6apcKVDev/rBQfwABTf
X-Gm-Gg: AZFdTZewN5utNIZPMuee+lm/FsUUCz5A4jbVVBwJMPClp5zuep8sYFKmygQlnFHJUwi
	kM8kDT0Q36zhnbcT2Io2t1gicBGTuUR7hD/1itHssfD8QBdUe4DoLS+CUx9anaGgnc/yY3c78py
	vBdznQ1W1zp2kmcid6PLK63Td3PSY2LUV2RW9tiBAFsz4ysTprFJ9i05YVhbPtZWVdiZqEh+run
	yXePSW0mu2M69jJvW0aB/aP5b14s6aBwRG3ZcezJ2cToMIbeNMMKTAMIfoEhopWc+l+GOXZ5buI
	W4ETrM1x0sxqxsHe4y+jsijVUiR49W4Aj0u/MeMDfBbFgopdbTGdMyqK5BbI+qn/B/02XOaBJ09
	iWKRByPDqg55zrOTvZ0ZjVfLRsUAiiFB2YdBy4OimPKhzTpqnjvhHSwoPv7wq5JgaMlwCWLFJlg
	zUIkuR+d1fAkaecs4q
X-Received: by 2002:a17:902:e541:b0:2f7:5ca1:d78d with SMTP id d9443c01a7336-2f75ca1d9b6mr11310475ad.64.1797866457192;
        Mon, 21 Dec 2026 07:20:57 -0800 (PST)
X-Received: by 2002:a17:902:e541:b0:2f7:5ca1:d78d with SMTP id d9443c01a7336-2f75ca1d9b6mr11310145ad.64.1797866456615;
        Mon, 21 Dec 2026 07:20:56 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7323c9782sm22230175ad.57.2026.12.21.07.20.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:20:56 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Subject: [PATCH v6 0/3] Add TPM support via Qualcomm TEE TPM TA
Date: Mon, 21 Dec 2026 20:50:34 +0530
Message-Id: <20261221-tpm_qcom_driver-v6-0-56e85a9ce48c@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAMVDKWsC/3XQS2rDMBAG4KsEr+ug98Or3KOUIEujVKWObUk2L
 SF3r+yUpuBkIxg0+v4ZXaoEMUCqmt2lijCHFPpzKcTLrrLv5nyCOrhSVwQRgRTFdR6642j77uh
 imCHWjmArCQJJW1KVV0MEH75W8fXtVqep/QCbF+a3I8I4lah8a7snNbs1hyFVrxlTsRJYMwzHL
 pyiybBmZ4AaUyW0YxwQZs0sFrg1Cepy3YXc7IyzxknPQFBKrPfUCSex4J5hrpjS2nOtOGXVMuR
 7SLmP3+svzHid6enCM65RLTwW3ghNmDeHPqX9OJnPJXpfjpWcyZ3RSG4ZUhiJjWix5MQZ9YShf
 wxGmG8ZWhjCpFXAEeEIDmMODxj2n9Fbhi1LKaVbrRBrjXwyDb8zmKAtwwtDnaYEGwsYPWKu1+s
 PguEJ5HYCAAA=
X-Change-ID: 20260831-tpm_qcom_driver-d21c720e73b2
To: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
        Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>,
        Peter Huewe <peterhuewe@gmx.de>, Jarkko Sakkinen <jarkko@kernel.org>,
        Jason Gunthorpe <jgg@ziepe.ca>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNyBTYWx0ZWRfX3Zs4n0Qkuocl
 +pjJ7aPxYIyDU3v3XK8VfKY7hRTS5pxMbeLVeu9ndPXU6xUE1GzhHS7AF+p749hAJiNx8AB7z/Y
 tLYpUZY+TugQ4W3KUewg2uql59ND8yI=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b2943da cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bC-a23v3AAAA:8 a=9jRdOu3wAAAA:8
 a=b45o4kL6AAAA:8 a=06eRtniramezx-Kds98A:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22 a=FO4_E8m0qiDe52t0p3_H:22 a=ZE6KLimJVUuLrTuGpvhn:22
 a=dhdsR-PFWuPJUldTnwXm:22
X-Proofpoint-ORIG-GUID: j3n3YvGUWHbBmf3HBkh09fA7Kc6RlxDz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNyBTYWx0ZWRfX+WlvRmsK84tX
 R/7wxgPNzIXLBRG9gNy82HcdTftXTRpiWK+FtIKqahmBNJXNK97D+5m5MflheKl9Q0tfP3K2kGh
 gc7nOWjIW59KWywDezHQaooXkuTDHz674m/RDIGH9slZHX51RciPpcM7tOswA5uuc2bzVscDlAr
 smYTNxSGd7454qbkmK7Qbg3DFUoQFrY3lb7HRrgfjySa5gdzD2S5fXwDAEMpy5zPAZtKJpFj9sG
 VbRFYL8MgumftWQ5kRM8wro87vcUGK4ebQy8b5srb4o6hh99P0JJwVS+w3Txj1W8gFgwKWj8wvN
 5K775Y2XaJv9SGiKtosf12eELXuq026E60yukT9VxVEX5e1/tdmPcQiBY25NpHmob8wWFy1a2V9
 /+Si1cm0YM4IlmhID5jhKiCCilU/MQhir7wfPFoH20uIhEThQ+4QGc9GpfEbe+ESj2fxLmcsmCv
 Zw++KfuqSwG0A7LLzsw==
X-Proofpoint-GUID: j3n3YvGUWHbBmf3HBkh09fA7Kc6RlxDz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1011
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210037
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-6.10 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[qualcomm.com:dkim];
	DMARC_POLICY_ALLOW(-0.50)[oss.qualcomm.com,none];
	R_DKIM_ALLOW(-0.20)[qualcomm.com:s=qcppdkim1,oss.qualcomm.com:s=google];
	R_SPF_ALLOW(-0.20)[+ip4:205.220.180.131];
	RCVD_IN_DNSWL_LOW(-0.10)[205.220.180.131:from];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[12];
	MIME_TRACE(0.00)[0:+];
	ASN(0.00)[asn:22843, ipnet:205.220.180.0/24, country:US];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[209.85.215.199:received];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_TO(0.00)[oss.qualcomm.com,kernel.org,gmx.de,ziepe.ca];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	RCVD_COUNT_THREE(0.00)[4];
	RCVD_TLS_LAST(0.00)[];
	NEURAL_HAM(-0.00)[-0.947];
	DKIM_TRACE(0.00)[qualcomm.com:+,oss.qualcomm.com:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 1584D4546A
X-Spamd-Bar: ------
Message-ID-Hash: 7Y43BRXQSLXOSJ5FKDUZHB4JEM3EXT6E
X-Message-ID-Hash: 7Y43BRXQSLXOSJ5FKDUZHB4JEM3EXT6E
X-MailFrom: kuldeep.singh@oss.qualcomm.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, linux-integrity@vger.kernel.org, Sumit Garg <sumit.garg@oss.qualcomm.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/7Y43BRXQSLXOSJ5FKDUZHB4JEM3EXT6E/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Qualcomm platforms with a discrete TPM (dTPM) talked to it directly over
a non-secure SPI channel from the kernel. Arm's Base Boot Security
Requirements (BBSR) v1.4 require that access to go through TrustZone
instead, so on affected Qualcomm platforms the TPM 2.0 instance is now
fronted by a Trusted Application (TA) running inside Qualcomm's Trusted
Execution Environment (QTEE), which talks to the dTPM (or implements an
fTPM) on the kernel's behalf.

This series adds a kernel driver for that TA, built on the QCOMTEE
object-IPC transport (drivers/tee/qcomtee/) already used to reach other
QTEE services.

This patch series functionally depends on below(first 5 changes specially)
for qtee service discovery.
- https://lore.kernel.org/lkml/20261105-qcom_uefisecapp_migrate_qcomtee-v6-0-c7d68ce05c51@oss.qualcomm.com/

Tested on Glymur-crd target with tpm2-tools utility.

Validations:
- Get capabilities
- Random number generator
- RSA key creation, encryption and decryption.

Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
Changes in v6:
- Rebase on next-20261218.
- Drop bounce buffer usage in tpm_qcom_send_command(Sumit)
- Drop error return on cmd_ready and go_idle.
- Link to v5: https://patch.msgid.link/20261120-tpm_qcom_driver-v5-0-3d9321ace107@oss.qualcomm.com

Changes in v5:
- Rebase on next-20261119.
- Fix qcom_send_command resp_len computation(Amir)
- Use dev_err_probe in _probe and return appropriate failures.
- Propagate dtpm transfer/end error to callers.
- Fix drv_data after tpmm_chip_alloc call.
- Link to v4: https://patch.msgid.link/20261019-tpm_qcom_driver-v4-0-6889b9804ba7@oss.qualcomm.com

Changes in v4:
- Add new line before goto label(Jarkko).
- Link to v3: https://patch.msgid.link/20261015-tpm_qcom_driver-v3-0-247c8e50250e@qti.qualcomm.com

Changes in v3:
- Merge tpm_qcom.h into tpm_qcom.c(Amir comments)
- Update return values of functions and drop certain error prints.
- Define locality_arg as default value.
- Add Jarkko's tag on all but drop from 2/3 as significant changes done.
- Link to v2: https://patch.msgid.link/20260907-tpm_qcom_driver-v2-0-71a6b1752da8@oss.qualcomm.com

Changes in v2:
- Use QCOMTEE_TPM_UID as 81 for service discovery in patch 1.
- Use FIELD_GET, zero initialised array and log improvement (Konrad)
- Improve commit title and other fixes (Jarkko)
- Split MAINTAINERS entry as separate patch.
- Link to v1: https://patch.msgid.link/20260831-tpm_qcom_driver-v1-0-6f16fa6924fa@oss.qualcomm.com

To: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
To: Jens Wiklander <jenswi@kernel.org>
To: Sumit Garg <sumit.garg@kernel.org>
To: Peter Huewe <peterhuewe@gmx.de>
To: Jarkko Sakkinen <jarkko@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
Cc: op-tee@lists.trustedfirmware.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-integrity@vger.kernel.org

---
Kuldeep Singh (3):
      tee: qcomtee: Register qcom.tz.tpm service for discovery
      tpm: Introduce Qualcomm TPM driver
      MAINTAINERS: Add Qualcomm TPM driver entry

 MAINTAINERS                       |   6 +
 drivers/char/tpm/Kconfig          |   9 +
 drivers/char/tpm/Makefile         |   1 +
 drivers/char/tpm/tpm_qcom.c       | 402 ++++++++++++++++++++++++++++++++++++++
 drivers/tee/qcomtee/call.c        |   4 +-
 drivers/tee/qcomtee/qcomtee_msg.h |   2 +
 6 files changed, 423 insertions(+), 1 deletion(-)
---
base-commit: adcad7f4e6332cff3d6d7165f41584899f598534
change-id: 20260831-tpm_qcom_driver-d21c720e73b2
prerequisite-change-id: 20260408-qcom_uefisecapp_migrate_qcomtee-13869d45e014:v6
prerequisite-patch-id: faf4520d818abf0d7533f71d9c8b9a8aade34626
prerequisite-patch-id: b487dfe2fbc076f4815dc6c73b9e68b0b78c961f
prerequisite-patch-id: 9f2c4ee37ba173bdc860f253d44974379f2cf125
prerequisite-patch-id: e86905ac6289821db30fd9a17f73e276e0a88363
prerequisite-patch-id: 09a86ee4de34e0c9cd2e4664c54a6473d7998299
prerequisite-patch-id: a940a0624f1e130d1fe5213952965aa469bf9547
prerequisite-patch-id: 7be993abea2ca36057d9352381a5890f50996dda

Best regards,
--  
Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>

