Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAD94606A329
	for <op-tee@archiver.kernel.org>; Sun, 29 Nov 2026 22:06:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UvegP5xq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vy9s7LpW
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 3CD44454C0
	for <op-tee@archiver.kernel.org>; Sun, 29 Nov 2026 22:06:46 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UvegP5xq;
	dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vy9s7LpW;
	dkim-atps=neutral
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 679B545399
	for <op-tee@lists.trustedfirmware.org>; Sun, 29 Nov 2026 22:06:41 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATKMJ1w709292
	for <op-tee@lists.trustedfirmware.org>; Sun, 29 Nov 2026 22:06:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Gxypddwix/L3/Mtd27w0d7w48FcfKm9Rj8LHDtY8pgY=; b=UvegP5xqKZTwsLfG
	+K8jShwycjJmsxvVIxsMrdR9f2s2uSEvCsndbhRYx5MEzDJB3Ve6voTLXy3QavSY
	EtNlx8qw5EaNs6MU1bVwi4Fi7aU92kzlqa59wppsm2TVEWN4FdT8bNQIMMaLTLVN
	nftaO1Orc6LgmLO6XE5ln8DG6720pfxk4+FzT9QlcF8Od3R08hgQB6s1KLU4KHCI
	lrNkcrgSGs2L3uAXMeL/RX4gWHKbdByYJ5+2mdKsk9n8S7A2QYIQsVz53V5nvH8X
	TgKaek6BPi4K6ZZwex5i7KQ2BxooQlHrQR75yPZ4hCpIyGy1wRldcJYeSyWtTf+4
	YfS6qg==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q1u3u82-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <op-tee@lists.trustedfirmware.org>; Sun, 29 Nov 2026 22:06:40 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdd9fa2a558so7788944a12.0
        for <op-tee@lists.trustedfirmware.org>; Sun, 29 Nov 2026 14:06:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795990000; x=1796594800; darn=lists.trustedfirmware.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gxypddwix/L3/Mtd27w0d7w48FcfKm9Rj8LHDtY8pgY=;
        b=Vy9s7LpWSwuuXsOxi7m+lTcdvtTcC6DSSzqa3fXWK5OgkvbqigfhylCZVoeHSjQiAN
         eIiCgw+YW3242+6fmjevrAGjrXTmcwIOH0M9dT5D8iCivqEPVlCGxIW4IMGjyIx0fJxF
         GIJZk2J8cxpuj1reL0tbcCNTCjaxjVl/c0XLTFKKhaRCPyrUaVs0dX6tuxdxVtRLSDoD
         SkaddhiJ+tarqBDMcIfRJMwc8/akUg6DIPTvQBS8gKl/E0tgTPi78urT4AjxqtITY3b8
         p97uvZt2W3iFYrnUri7gUkVdQ/GBpVfITd87StMnOzQuw01xku+17xeML3ST/qqCXmCl
         8quQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795990000; x=1796594800;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gxypddwix/L3/Mtd27w0d7w48FcfKm9Rj8LHDtY8pgY=;
        b=gr+iWRH0fSW6ufm75O6E54k0laAJ0J80r48KA98nR/lx5vCYQkX0wB2DrbdKp6XMpF
         YtVOEGTt/N9trzOHqlBcUT3G7r1rM6Evqe7QY5WVeh3LHuwzlV858ZAu1RvcaxGQ0xpM
         5/nCAKM/prxCWY0Pa1+XmWzj4qp5UaBOpd31hlCfDmx1qSYmfFShh+NEmM96P79glGZS
         aCVQvcihNVt71m9kxRTQBgcIbYv/MELBMCNumkwd5pASBhmCfT/QqOCFTZN/IKD8TRSx
         WZR1u+vqM5yav87ebC+/HCckoiJn3L7YJu3r3UhZsniCmIkjkeK8sUBiY10WWFBRh2Hq
         smAw==
X-Forwarded-Encrypted: i=1; AL+hErFJI3RHir8vGb2L0X4aPToYX8ZvY3eztAtyC5+L0K8m46PvwXGgksIXgvBaeoul7JwkUQjC2yM=@lists.trustedfirmware.org
X-Gm-Message-State: APuU4Z9Bg6XJqH9xokoEjL+BMP8REKdXJFTevuE9BavzmeOzSoSTkIrH
	IoUvdZwhrGdajai5vRsoTorsNYO1OQrtTYQnBgPjrFrJ9TOndqJk52m2CS2iN8lWUfshpR74WK3
	nEcxb7lTZCFalMvhg9Z62PSHPC0VGkW/FvHgMN0FnHy5VkzXN6pNKZesLsnPQTrP2HGEsVvo=
X-Gm-Gg: AZFdTZc58ipCHZUxqaK725y41qKhyZARpRvt2q/ce1rRMUPmxGQ9H0l9AUlYnHUY3Ad
	R4mA6qZpPe5z/+bn2Pk/6MCLQX9w5/kCuQX4c+n+yzotjd5Tr8Fo/GCpMLHT1a7R0BFOZNBxc+X
	BdBAVxSdEifyEeDGf8N2ZIGKtF3jL9vvU916BeqHwmQi6OY/IOQvoJvoQdkIAoCfY6B8GgL8fim
	MQoiXefo51Ctbd6L97OPW5zg3tTnWQsWrT3q5o47cwTO86gZwmI4Rfo6ve++vH/DCZ4XxtsT5vn
	cgAgdLM6xcmktV2FwQBxt9GjEbps8e98WIuJzl8pt56fVkpc3m52tiGI3t23OaUaU/JY05r2KGx
	IymHC6/bTwQxhVVseuU8ElmkgM+Z+gmHi0pIf/gMKCRx1vDjgyOh/wjPPvP1fyr+JwG2xZiEd08
	eAzDQ7
X-Received: by 2002:a17:903:2b0f:b0:2ef:d981:9576 with SMTP id d9443c01a7336-2f03f181ee6mr319140025ad.54.1795989999731;
        Sun, 29 Nov 2026 14:06:39 -0800 (PST)
X-Received: by 2002:a17:903:2b0f:b0:2ef:d981:9576 with SMTP id d9443c01a7336-2f03f181ee6mr319139835ad.54.1795989999249;
        Sun, 29 Nov 2026 14:06:39 -0800 (PST)
Received: from [192.168.1.86] ([65.181.12.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0c1430b9bsm96567535ad.0.2026.11.29.14.06.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 14:06:38 -0800 (PST)
Message-ID: <70d0aca9-70a2-4e24-aded-511b4284568e@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:06:33 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 1/3] tee: qcomtee: Register qcom.tz.tpm service for
 discovery
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>,
        Peter Huewe <peterhuewe@gmx.de>, Jarkko Sakkinen <jarkko@kernel.org>,
        Jason Gunthorpe <jgg@ziepe.ca>
References: <20261120-tpm_qcom_driver-v5-0-3d9321ace107@oss.qualcomm.com>
 <20261120-tpm_qcom_driver-v5-1-3d9321ace107@oss.qualcomm.com>
Content-Language: en-US
From: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
In-Reply-To: <20261120-tpm_qcom_driver-v5-1-3d9321ace107@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA4OCBTYWx0ZWRfXzOuTuk4Lshc2
 CKFnUtfmMf3T+RwUZQ8GJE9Pgc7DNT2C8thotc7G7RyYs3VM5Jy30v3YacfB4p6gSDDfybRH1z5
 P8H82wVJjTxeMZ41WyVRWvcTpeQNZ/1nbmoLfT8UcDUtnIx6wypXivMHY+5wbGraQR7mxPLhWX1
 kggdzgPRJbgX+G7AXbTkBFziEzaLcNuUlN4BICW3bxm6zULeIHbRwVC1wcoJRB4b640I8QdaCQo
 2/62TfqXMKxph9Wtg0C8vLjzFYeZPqMVXTzNLVDcrJn12ZHMDWxlZVx8h8ssqpO/WrE05i/c5BB
 ewQNDNw5MVHjVmcQpMKeX9UeftfivCwZf746tM7p6zrBgYwLB/wIBFBnYk7X5eXh87ty0S4VQrG
 +jTyzmQ4/uTJ5+VM5m25hZ3sgxleYXitc27MTJl7Rjer+PqRcZL+eJGsssYDGXVFcntRJjvDVFg
 bU3jSM/1dhfTahia4eA==
X-Authority-Analysis: v=2.4 cv=Dv3Da2/+ c=1 sm=1 tr=0 ts=6b0ca1f0 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=Vx9KrvaR4AhdpYmLtaB/Kw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=FIGAOsSgX-vrdh4HXBUA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA4OCBTYWx0ZWRfX4DCB3Y+2H0v6
 th3hfwq0+ivkdeRtf/P4ExHW3PWI0vuD6+fg71GGV2dQVes+vMusAJAXdAzCsDvK28Ll9cl97YB
 +TZXMjFG5XULvgHF9bdsrBkHM1kQTb8=
X-Proofpoint-GUID: n1XSUlnYb5Dj2kHd0_jbOvpEMtGUvW8W
X-Proofpoint-ORIG-GUID: n1XSUlnYb5Dj2kHd0_jbOvpEMtGUvW8W
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 malwarescore=0 adultscore=0 bulkscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290088
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-6.00 / 15.00];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[qualcomm.com:dkim];
	DMARC_POLICY_ALLOW(-0.50)[oss.qualcomm.com,none];
	R_DKIM_ALLOW(-0.20)[qualcomm.com:s=qcppdkim1,oss.qualcomm.com:s=google];
	R_SPF_ALLOW(-0.20)[+ip4:205.220.180.131];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	ASN(0.00)[asn:22843, ipnet:205.220.180.0/24, country:US];
	FREEMAIL_TO(0.00)[oss.qualcomm.com,kernel.org,gmx.de,ziepe.ca];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_SEVEN(0.00)[10];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_IN_DNSWL_NONE(0.00)[209.85.215.199:received];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	DNSWL_BLOCKED(0.00)[205.220.180.131:from];
	RCVD_TLS_LAST(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	RCVD_COUNT_THREE(0.00)[4];
	DKIM_TRACE(0.00)[qualcomm.com:+,oss.qualcomm.com:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 679B545399
X-Spamd-Bar: ------
Message-ID-Hash: HRPNGM335BU4JEG2EYCQBUUGCJKPLFTR
X-Message-ID-Hash: HRPNGM335BU4JEG2EYCQBUUGCJKPLFTR
X-MailFrom: amirreza.zarrabi@oss.qualcomm.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, linux-integrity@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/HRPNGM335BU4JEG2EYCQBUUGCJKPLFTR/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 11/20/2026 9:53 PM, Kuldeep Singh wrote:
> Add "qcom.tz.tpm" (QCOMTEE_TPM_UID) to qtee_services[] so the TPM TA
> is enumerated as a TEE-bus device, allowing a client driver to bind to
> it via its generated UUID.
> 
> Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
> ---
>  drivers/tee/qcomtee/call.c        | 4 +++-
>  drivers/tee/qcomtee/qcomtee_msg.h | 2 ++
>  2 files changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/tee/qcomtee/call.c b/drivers/tee/qcomtee/call.c
> index 96badaf98795..0c9fec95c9aa 100644
> --- a/drivers/tee/qcomtee/call.c
> +++ b/drivers/tee/qcomtee/call.c
> @@ -747,7 +747,9 @@ static const uuid_t qtee_service_uuid_ns = UUID_INIT(0xe1b48857, 0x6154, 0x49f9,
>  
>  static const struct qtee_service qtee_services[] = {
>  	{ "qcom.tz.uefisecapp",
> -	   QCOMTEE_UEFI_SEC_UID }
> +	   QCOMTEE_UEFI_SEC_UID },
> +	{ "qcom.tz.tpm",
> +	   QCOMTEE_TPM_UID }
>  };
>  
>  static void qtee_release_service(struct device *dev)
> diff --git a/drivers/tee/qcomtee/qcomtee_msg.h b/drivers/tee/qcomtee/qcomtee_msg.h
> index 9278a361dc70..9fff9dc5fffb 100644
> --- a/drivers/tee/qcomtee/qcomtee_msg.h
> +++ b/drivers/tee/qcomtee/qcomtee_msg.h
> @@ -106,6 +106,8 @@ union qcomtee_msg_arg {
>  #define QTEE_VERSION_GET_PATCH(x) ((x) >> 0 & 0xfffU)
>  
>  #define QCOMTEE_UEFI_SEC_UID            413
> +#define QCOMTEE_TPM_UID			81
> +
>  /* Response types as returned from qcomtee_object_invoke_ctx_invoke(). */
>  
>  /* The message contains a callback request. */
> 

Reviewed-by: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>

- Amir
