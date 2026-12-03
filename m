Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDA33606A322
	for <op-tee@archiver.kernel.org>; Thu,  3 Dec 2026 06:44:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NMz5P7cQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=STtzxrF3
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 237804553B
	for <op-tee@archiver.kernel.org>; Thu,  3 Dec 2026 06:44:34 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NMz5P7cQ;
	dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=STtzxrF3;
	dkim-atps=neutral
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 2785744F27
	for <op-tee@lists.trustedfirmware.org>; Thu,  3 Dec 2026 06:44:28 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B33674p707837
	for <op-tee@lists.trustedfirmware.org>; Thu, 3 Dec 2026 06:44:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=; b=NMz5P7cQTwj/+5BP
	Y9ZBtBKMSXOYtWJ2E87CxRSqhLh5t5EJaQRQwXUoq4CVBQ3J8+C+lAYy2Lr1i8yC
	3ZVShWVdBDbvAX+VobIH4+Czwgt9jL0FMW3JyfgJkfHIsXSx7iJBvOmZeUDG1jnG
	E4aMMbUl8Dla6EZxKWLUw3t9xiVB8aTV9shlbQtrYl+geJlyq+oTOPOX889mbR8n
	NJI7OUSYqTeS+d+lMWXkBypOQEj39SbohrRagxtB2UVOYZ0CRGzTtcb0wxf/Vgry
	d8D8srH6uDXsh4eyZhkt40f+AbNcHJ8WGC9u88XNEplfTj0U/hVKi83djQEjK1Sa
	+c61iA==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaqrtau4v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <op-tee@lists.trustedfirmware.org>; Thu, 03 Dec 2026 06:44:27 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b502255651so222367787b3.1
        for <op-tee@lists.trustedfirmware.org>; Wed, 02 Dec 2026 22:44:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796280267; cv=none;
        d=google.com; s=arc-20260327;
        b=HyDJK40hmCjpGK3L8pGMrP65Msl3abK0cHgd63EdJ82INQO1PnasbMVmXjNMUs9BnF
         SWmUl9T2YCayO20cMTWsofEtJ51lGfUKk7hKYzS7E3413UuHjt9qWfXEneDw9+MahZMS
         U8HqgF1tDHdpLqx2NhcoUgngHEGAEdrchF/OgJscNbHafSJr99U2kXMO/5fvUE4TV5hZ
         GeIMgx442a43Tv7K5Ri/mZ99mUpxWxczomvLZMqcpvrGR84RzY6Gcro0hp6GU9ODNk+i
         fZnjR3D6jJ4WNtm8rnD/vyEuGVnHdTMvaT3pGm2lZFIgIfSy70VhFp46bTtvK1Jbfj7s
         k5kQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=;
        fh=SyFoJT1IYz1zVE+B4vX6IgXQgrIHphEnjaRdqnUSMAk=;
        b=WdD0WesPq2PHLU3YjFuNcFgYrwL9kfinsdsxK6jnfylNdw2IzDtrfq69RFdZrkXa0j
         ACFrW003KUqwZrr4LhIwKnxJrKO35VIWP+KYLSfP/ycBfUT8S3mewLtINPOskfuza5a5
         8scKm7QM6ID/5vFUqkoWiemco8HVso76lEg+48xI7xFrjB+qk6gPIH6AsMa23X6Y2zAI
         mPbLCUW3sO8xwrUdzGJv9B3aoqwi9aNulY/n9NVT1uzxm1yedMKPdH5ISFflbZUbfob4
         Dpvuk2dCwVWEqubirNThL8ltULzXxgCzDeG2UnpB3hFFiWbiFBu7OkA3U72luSg9LVKW
         DVpw==;
        darn=lists.trustedfirmware.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796280267; x=1796885067; darn=lists.trustedfirmware.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=;
        b=STtzxrF3OHSFeqylUfPV9VfiWOLaX4fvhLtBJClgro6wfAnKnnUzuhHovOoMYwThun
         8wmcwpqOyAHJ2YM5AWR7tVri12Y8CmxSp2/lfukNdy7pbCPzTZKzQmxy/UVBxbTM1WJj
         Gy7xxP0xK5nGBLIneLmKwt9gu0XbfPil2k8KJ1AKQSUM/M/h1F5zrBg/KfZg/6NmPE5f
         1zgo63mTnSVvLLLJReKhL4jMfuys6F3XlO73XYEWti9JZkGnkmux4urptV20OfPWBs8E
         QBDxBMbNi1Q4ZaOt+WsRv9zSl1A8027UlLIITaj3mJiOnqcEB1G5vtveEJYAZP3l9O38
         MO0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280267; x=1796885067;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=;
        b=U92WLb3DlAB9Ux6pari/Om4mlrg91dIc6+5wdc2SH6dTp8m8LKrSHWoqPb4QVLBJKh
         mETJKOUTeg1v4U3+kJB5iFXOQlGtl5dj5PW9NqdlXFYX5zkPB2PQsnlEetrWLEgExDCQ
         V1RjnYrikdQlND0Ze/+A4J/gGXB5lhlTi9OZFHKvX+9WHxUAHN/sOWPg69pTSiwzGzHb
         BtvYU50X4nstcyreYaEy2u79ha5QcMolsD9sxZzfDAXW2fVPy/7kcP52nSYSkeUwvtc+
         16cI+XxbaxGhS9B4MBHXBVRUtcrwJHrSGdDSITRNTo0Osl2SO14/ZlcuBOrLAaAJ/gDY
         Z3Sg==
X-Forwarded-Encrypted: i=1; AL+hErF8e811Wih20JT49OjBoq/uvPQ51cfFho6rsV2JjZjl2Kv3q1gCowmi1evWeMWWoD6KXkETCSg=@lists.trustedfirmware.org
X-Gm-Message-State: APuU4Z+PvR1SB64ww4ajdkNHsWif1G48l1e6BhMMCmuCSPeqJ3YTPJZq
	S724AxtXc9hjWK61o1K+PQXcFLsNzrjtyybS5Pe+hHullekugN7xF/eiOG7YVT2y8n6PSZaNwFF
	7GpifZqx5tAPckzpnLz+dODgJGo0ZqAoLHdWe4zWAsvXPjgRWT0Vi/Cyljs5Nbs0NVggq4Z4zVG
	WUcCc1dMRUYAh77LwPPLTTZuOMklOXsAoAwG0R6m9yRPFDvB4=
X-Gm-Gg: AZFdTZeu/yg8pmKi+9S4/wjbtDpsi2YnwTojDVfkbG2Iy13mDy/TbGH15xKKUJWN8J1
	HDwXRHSoPYecb6JCRqUzF+9ZxOacjydnYOe0W9WIpyKarbXL0DcQ1ayIbkHAZabOEDDtJXu8LDl
	oMkQkzsQ+v7msSPoVnVPCUJW/3QZXxbRFBlMsCEqaeWE4lv1EqSunR7795SQ==
X-Received: by 2002:a05:690e:118b:b0:67a:2a60:3556 with SMTP id 956f58d0204a3-67e8a56393cmr6062451d50.156.1796280266906;
        Wed, 02 Dec 2026 22:44:26 -0800 (PST)
X-Received: by 2002:a05:690e:118b:b0:67a:2a60:3556 with SMTP id
 956f58d0204a3-67e8a56393cmr6062408d50.156.1796280266444; Wed, 02 Dec 2026
 22:44:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261027-pas-id-media-v10-1-8a5312d3050e@oss.qualcomm.com>
In-Reply-To: <20261027-pas-id-media-v10-1-8a5312d3050e@oss.qualcomm.com>
From: Sumit Garg <sumit.garg@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 12:14:15 +0530
X-Gm-Features: Aa3M54pCcydkJ-vKt-pZjD57HrWz73ChIvZIpjgfLRVnzhpN5FP4g04TvlGSzD0
Message-ID: <CAGptzHOqYRK9c4iQTzX9rpwWuiy2u84CUwOtC=jSSg3_FS7L-A@mail.gmail.com>
Subject: Re: [PATCH v10] media: qcom: Pass proper PAS ID to set_remote_state API
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, bod@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: si7QxGN_60hXfuMp5jBRX2DmWR6n_tfp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfX63XlTWMp7RkK
 hvLbbZbNfSUobPtUFg8QIpXNiTKsAffDQBGvZEZy+tV+yD1PySXVq8kfhd4mD+2wA1Putyz/37q
 51SAYN6MWyJKC4uW++3DWaBEhmauZkU=
X-Proofpoint-ORIG-GUID: si7QxGN_60hXfuMp5jBRX2DmWR6n_tfp
X-Authority-Analysis: v=2.4 cv=B54sQ+tM c=1 sm=1 tr=0 ts=6b110fcb cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=iTN_uy6KaVb--KMa9i0A:9 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfX63iDULFb/8GT
 6JhmOr5nqjdDompgAQQSjt7otNwyX12Ur0Z+Q1mCXOubMG1xZ4aVf1z1i7zzJGEgcMzXZlxC9oj
 T4QHcDlyxV084dORfhhjqKgrTJ2KDLzi2g+Vz5AbjcSj1V1b4xtRfWzAmoFSc2kFlQjoKyuBfQO
 8ndmIXTYSK86kiTD5IUkj7EyqOUuIgemaPjGOst8gc8fnYT5HIXV8vmj0+VJv0TTl3o/ryzKWrg
 0wJK99DxVN88TFnbFGqIKmH2JT990trd0rszoS/Ejp2vcGpPKzl3fG3/hOcJeymmCe/hq1ClU6a
 AINLeSNpOyzruwT0Yz4NCUPWZxDsoWcOef2QS41nPCA5U0F0gdtrBMfbn02U3SrVQD5DyNBz5hU
 1mJH/AXjc0Ri0oOZfAap335SJ3zC5mAHJZDb9We/+OImSBVIzGxY3QAgH+I0M2xfCIpYw0QZUhf
 yAQxuKCWlqJnB8SojIA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1011 malwarescore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030026
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-5.60 / 15.00];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[qualcomm.com:dkim];
	SUSPICIOUS_RECIPS(1.50)[];
	ARC_ALLOW(-1.00)[google.com:s=arc-20260327:i=1];
	DMARC_POLICY_ALLOW(-0.50)[oss.qualcomm.com,none];
	R_DKIM_ALLOW(-0.20)[qualcomm.com:s=qcppdkim1,oss.qualcomm.com:s=google];
	R_SPF_ALLOW(-0.20)[+ip4:205.220.180.131];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_IN_DNSWL_LOW(-0.10)[205.220.180.131:from];
	FREEMAIL_CC(0.00)[kernel.org,vger.kernel.org,lists.freedesktop.org,lists.infradead.org,oss.qualcomm.com,poorly.run,linux.dev,gmail.com,somainline.org,ffwll.ch,lunn.ch,davemloft.net,redhat.com,linaro.org,qti.qualcomm.com,lists.trustedfirmware.org];
	FROM_HAS_DN(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	RCVD_TLS_LAST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[qualcomm.com:+,oss.qualcomm.com:+];
	MISSING_XM_UA(0.00)[];
	ASN(0.00)[asn:22843, ipnet:205.220.180.0/24, country:US];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	RCPT_COUNT_GT_50(0.00)[50];
	NEURAL_HAM(-0.00)[-1.000];
	ALIAS_RESOLVED(0.00)[];
	TAGGED_RCPT(0.00)[dt,netdev];
	RCVD_IN_DNSWL_NONE(0.00)[209.85.128.198:received]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 2785744F27
X-Spamd-Bar: -----
Message-ID-Hash: A54MZGUHBL2JAYPGTOTZNYYGUSHE2KUD
X-Message-ID-Hash: A54MZGUHBL2JAYPGTOTZNYYGUSHE2KUD
X-MailFrom: sumit.garg@oss.qualcomm.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Sumit Garg <sumit.garg@kernel.org>, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, linux-media@vger.kernel.org, netdev@vger.kernel.org, linux-wireless@vger.kernel.org, ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, robin.clark@oss.qualcomm.com, sean@poorly.run, akhilpo@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev, jesszhan0024@gmail.com, marijn.suijten@somainline.org, airlied@gmail.com, simona@ffwll.ch, vikash.garodia@oss.qualcomm.com, mchehab@kernel.org, elder@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, jjohnson@kernel.org, mathieu.poirier@linaro.org, trilokkumar.soni@oss.qualcomm.com, mukesh.ojha@oss.qualcomm.com, pavan.kondeti@oss.qualcomm.com, jorge.ramirez@oss.qualcomm.com, tonyh@qti.qualcomm.com, vignesh.viswanathan@oss.qualcomm.com, srinivas.kandagatla@oss.qualco
 mm.com, amirreza.zarrabi@oss.qualcomm.com, jenswi@kernel.org, op-tee@lists.trustedfirmware.org, apurupa@qti.qualcomm.com, skare@qti.qualcomm.com, linux-kernel@vger.kernel.org, gourav.kumar@oss.qualcomm.com, Eric Dumazet <edumazet@kernel.org>, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/A54MZGUHBL2JAYPGTOTZNYYGUSHE2KUD/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Bryan,

On Tue, Oct 27, 2026 at 5:32=E2=80=AFPM Sumit Garg <sumit.garg@kernel.org> =
wrote:
>
> From: Sumit Garg <sumit.garg@oss.qualcomm.com>
>
> As per testing the SCM backend just ignores it while OP-TEE makes
> use of it to for proper book keeping purpose.
>
> Reviewed-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
> Tested-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com> # Lemans
> Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
> ---
> Changes in v10:
> - Resent standalone, as all the earlier patches of the series are merged.
> - Link to v9: https://lore.kernel.org/all/20260702115835.167602-11-sumit.=
garg@kernel.org/
> ---
>  drivers/media/platform/qcom/iris/iris_firmware.c | 2 +-
>  drivers/media/platform/qcom/venus/firmware.c     | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
>

This small patch has missed multiple release cycles and not been
picked up. Are you fine for Bjorn to pick it up via qcom tree instead?

-Sumit

> diff --git a/drivers/media/platform/qcom/iris/iris_firmware.c b/drivers/m=
edia/platform/qcom/iris/iris_firmware.c
> index 21f57d37da18..ed2bd0e83797 100644
> --- a/drivers/media/platform/qcom/iris/iris_firmware.c
> +++ b/drivers/media/platform/qcom/iris/iris_firmware.c
> @@ -262,5 +262,5 @@ int iris_fw_unload(struct iris_core *core)
>
>  int iris_set_hw_state(struct iris_core *core, bool resume)
>  {
> -       return qcom_pas_set_remote_state(resume, 0);
> +       return qcom_pas_set_remote_state(resume, IRIS_PAS_ID);
>  }
> diff --git a/drivers/media/platform/qcom/venus/firmware.c b/drivers/media=
/platform/qcom/venus/firmware.c
> index 3a38ff985822..3c0727ea137d 100644
> --- a/drivers/media/platform/qcom/venus/firmware.c
> +++ b/drivers/media/platform/qcom/venus/firmware.c
> @@ -59,7 +59,7 @@ int venus_set_hw_state(struct venus_core *core, bool re=
sume)
>         int ret;
>
>         if (core->use_tz) {
> -               ret =3D qcom_pas_set_remote_state(resume, 0);
> +               ret =3D qcom_pas_set_remote_state(resume, VENUS_PAS_ID);
>                 if (resume && ret =3D=3D -EINVAL)
>                         ret =3D 0;
>                 return ret;
>
> ---
> base-commit: d135ab453a7400a34930bdda1ef4bdc8acfac80e
> change-id: 20261027-pas-id-media-7cc70fc5716f
>
> Best regards,
> --
> Sumit Garg <sumit.garg@oss.qualcomm.com>
>
