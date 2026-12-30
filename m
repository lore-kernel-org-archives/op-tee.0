Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B760A606A335
	for <op-tee@archiver.kernel.org>; Wed, 30 Dec 2026 00:45:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bdoATACR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Eu8VY1bg
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 05AF95037E
	for <op-tee@archiver.kernel.org>; Wed, 30 Dec 2026 00:45:34 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bdoATACR;
	dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Eu8VY1bg;
	dkim-atps=neutral
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id E943C45067
	for <op-tee@lists.trustedfirmware.org>; Wed, 30 Dec 2026 00:45:29 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNcAtb1140579
	for <op-tee@lists.trustedfirmware.org>; Wed, 30 Dec 2026 00:45:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lQ8/KjVGDB46O8fEfIFe5ARUmF8zmBRptwqq4dM8ih4=; b=bdoATACRStb8GMEg
	hicuSRitUYGarahMzV7rx2OltGF2hBpZ/RASwiPHFNDdAztOTGwcK5x8YTDlzz9M
	4nr0Vvy85KJ1vgFlGZusewHUDPkRDG4kQZaHYer+Azi/oRDnENOLX9HIHXbKbG0M
	bA9MYWUWU/Z31hjc2pHrFdDVqs1YAcxxXTftxDsbqCNjGPfwv/c4W03dwTnnJuv9
	de7i9nVcS4STk56s42JVo3IphDOAZPfwZTgTmQsJdeQ1zAnF3S73GGFi0cBIpoMA
	iRgtPG+2A2d2SUnOa84zqfhaPXhccV9eyQm9e8Iv278ChXuxbrT8HlRE3zcx26PU
	R79A7Q==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jv8kpap8m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <op-tee@lists.trustedfirmware.org>; Wed, 30 Dec 2026 00:45:29 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f7316bfdd6so66698085ad.3
        for <op-tee@lists.trustedfirmware.org>; Tue, 29 Dec 2026 16:45:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798591528; x=1799196328; darn=lists.trustedfirmware.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lQ8/KjVGDB46O8fEfIFe5ARUmF8zmBRptwqq4dM8ih4=;
        b=Eu8VY1bgciATzk8gIuSoPv1Eu0l+EIArqG7gshh3cRPqTzVi9InbyYH+n9WYHUhYzA
         y+hNM8e3JobR5YNAlf0JybseDnZ4wzpcKC9nr0hE7iw1XcF2IBisSzqPZ7BpiJ0NvMjY
         lDEQEQgRDBilxXPSeUTzMCs152g3jHbbHYtBcQQ4nfVeulbBjheJYmyanX4yBcyhzszf
         /o0VEoS4FXr9LNqdbnFVezSY3kDsBnkvdoUhKt5bEiWtmoumJFbB/UIZvc1p5FfqkM7Z
         5xzW4KcFMFJliLhom1PeRzaFxCcDvVZeis6eeNbNkGp2Mb2pNULKfYhkWGcR1yc5vW5P
         1eTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798591528; x=1799196328;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lQ8/KjVGDB46O8fEfIFe5ARUmF8zmBRptwqq4dM8ih4=;
        b=QH/SjpIs42/2n6EuMavPGmQiOTFhSrV6ein1Fxy5sEsn5aDft7fmi86S8SPOKLdP/v
         eizywiy2Hej3SlJ8Pg6F+SvE8dF2IHYe8JcwvigHabdzYmnZsnMJ9lVpi1xw5QUIgako
         ubJwefSCBgW0HNP0tKeTLcI8orD9w13iGo+OBNjBzY688wVy4LIcXfRpoWiOgYzVSkiM
         lqWRFD8bImYZNFH8iIsVXRVbN9VavQEr+3aeEbvMdICIwJX5hHelarwd2DaWLZOqq5Tx
         LzK3w1Fg8Ra5YhptZCaXlAld6H4WZV2XGGC39b1jRJNiuAE0q75gMnBXdE/2tbQgm0N/
         44tg==
X-Forwarded-Encrypted: i=1; AL+hErGDMVnpyAGt1zMsmBZQfLD6KMjW8GnQwn2ltnfj6vQCJwH3ZOVZdhINL5+QjQ5v+YqXFYGSA3c=@lists.trustedfirmware.org
X-Gm-Message-State: AB4q+uFSYdfmuYtF0iS96FTe33mExY+9Ph07rXXHXBfBLnzMXnHVlpfZ
	6mHBWwDNdJa6Zr2wjdxrPkQ71VLtLiArmFwD98h3tWSVYLzuiSK3g/GR/xg0zga79ikWU4lZ395
	PZbdGaOYzElHVAFH2f/bewWIWgx2MOn0NHbnRRrYPo5uGmy6vj0qxButKt0exQpSSPQ/FCZU=
X-Gm-Gg: AZFdTZdj7iOwcdVQrY6QjPMM8VJO+doNw8NqRm2gmm6u/5EwUu/GEpXbyvIoVvCVQO0
	+vc01laP+s6gjK/d+tEW0w6DzFdFpJernPNbWxbkHzKDqe1LjTbJuEg1qdep3P8fYpJeNMOkPgO
	8P0Ru5AILINsm7X9C0Z4M+V8Zbe4E04u76xLgoz3eWNIB7Hs0PTqo6Lq1c+8r4M6vPINia85uiq
	wY6zjc9tgw2Jc5btqMHzDiuQs2YJL2jRfOWvZAN1BXB1G7F0sSddq6mQBOR32FPkT0ogIKWRo8o
	ccOt+c3EKkRAK3UYYZL1HCWIUgWjWR+Q4dZzJ2B4ea9wtf8RDzAl4vYisXszyrZ6Oc73ZRfTAT+
	H7h6lR2ifQfChM1IbfnrIqrr9ObL+Tij/T5WoWWe4a+RqVU76PokapK5s+ZwtGLOKo9uSeVWTFm
	rRg2EKVQ9zpAExj0j+e4nmJADM49zhzY8Tuxdyb7av/7CXWsgE2LhOv/A=
X-Received: by 2002:a17:90b:4d84:b0:3bb:c3bb:ce02 with SMTP id 98e67ed59e1d1-3bbc3bbd4famr19114529a91.8.1798591528087;
        Tue, 29 Dec 2026 16:45:28 -0800 (PST)
X-Received: by 2002:a17:90b:4d84:b0:3bb:c3bb:ce02 with SMTP id 98e67ed59e1d1-3bbc3bbd4famr19114506a91.8.1798591527435;
        Tue, 29 Dec 2026 16:45:27 -0800 (PST)
Received: from ?IPV6:2406:2d40:1b46:8208:1ee8:14fd:283e:2e64? ([2406:2d40:1b46:8208:1ee8:14fd:283e:2e64])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm50843561a91.5.2026.12.29.16.45.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 16:45:27 -0800 (PST)
Message-ID: <47444205-b5e4-4843-a007-ff755c0ce134@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:45:21 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] tee: qcomtee: user: reject a response to a release
 request
To: Hungyu Lin <dennylin0707@gmail.com>, Jens Wiklander <jenswi@kernel.org>
References: <20261226000750.58504-1-dennylin0707@gmail.com>
Content-Language: en-US
From: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
In-Reply-To: <20261226000750.58504-1-dennylin0707@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: bWrNR_UU3hQwAd_BwXiZq51mblfzkdFc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAwMSBTYWx0ZWRfX6gfL7aCo3EZ8
 ECyiPC0zRQ4+hlzXF4ksqo8rTslcYYsIL1ijFdtrE+RhVTSahhyyHvtJ/SipYJIdiZYh0PgHlsK
 M6R/WtLwvaDjMtbNg+YmYlX2UK5oR80=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAwMSBTYWx0ZWRfX1AFfr2uhT66X
 bkjXySsmf/f395zl2LslZQl4OEdJPoar0iD0RO9JBaIinZ5HiiC7gvcFYcOp8TIpI601/0IZUH/
 +NDiW0by7zLVLWqLmcY9Bw93zJZEYEoaP8Eyip7M9nHyS9a+KeA3DsXE2+7wOd79i/nHyMrt8pc
 Te11krewFPBHmHzUvu1+clsRguG+6CRXV9959wgOX8l7A6nRwiCjDOU3IBsgb1qzZ1mqu2SNMZd
 Ic7tJpcTz4HCKWjtFXl0p5U7DhW8VhgwAK292qVu0uk6xZ3p9wSMjnB4nUiegI/Qnz/KTOZbykp
 ESwOaY6ujeAUNU0E5tgGhfCIG0qKwAwwDCh9UahWCuo6LOX1NWUKeyG4oM+YUJ4Sp/DI7RPUTKk
 Wm9J+z+jRM+TMyIdiis4UMKV1mVaOlLsLgYbV0MWf/CSP+FK6weN++Jzj8DcZ1mOiquzu7hQ+bk
 tuasmbgpLj13YPryTng==
X-Authority-Analysis: v=2.4 cv=bZr+w+PB c=1 sm=1 tr=0 ts=6b345429 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=BjNYZ6Cqun6gM-RNZHgA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: bWrNR_UU3hQwAd_BwXiZq51mblfzkdFc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 impostorscore=0 phishscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300001
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-6.10 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[qualcomm.com:dkim];
	DMARC_POLICY_ALLOW(-0.50)[oss.qualcomm.com,none];
	R_SPF_ALLOW(-0.20)[+ip4:205.220.180.131];
	R_DKIM_ALLOW(-0.20)[qualcomm.com:s=qcppdkim1,oss.qualcomm.com:s=google];
	RCVD_IN_DNSWL_LOW(-0.10)[205.220.180.131:from];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	ASN(0.00)[asn:22843, ipnet:205.220.180.0/24, country:US];
	RCVD_IN_DNSWL_NONE(0.00)[209.85.214.198:received];
	FREEMAIL_TO(0.00)[gmail.com,kernel.org];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-0.960];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[6];
	DNSWL_BLOCKED(0.00)[2406:2d40:1b46:8208:1ee8:14fd:283e:2e64:received];
	RCVD_TLS_LAST(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	RCVD_COUNT_THREE(0.00)[4];
	DKIM_TRACE(0.00)[qualcomm.com:+,oss.qualcomm.com:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: E943C45067
X-Spamd-Bar: ------
Message-ID-Hash: RAFKTNX56XIJEPC2FXU6Z7IBQTCO6XCD
X-Message-ID-Hash: RAFKTNX56XIJEPC2FXU6Z7IBQTCO6XCD
X-MailFrom: amirreza.zarrabi@oss.qualcomm.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Sumit Garg <sumit.garg@kernel.org>, linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/RAFKTNX56XIJEPC2FXU6Z7IBQTCO6XCD/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Hungyu,

On 12/26/2026 11:07 AM, Hungyu Lin wrote:
> qcomtee_user_object_release() queues a request to tell the supplicant that
> an object has been released. No one waits for the response, so the
> completion in this request is never initialized. However,
> qcomtee_user_object_submit() only looks up the request by its ID and then
> calls complete() on it. A supplicant that answers a release request with
> TEE_IOC_SUPPL_SEND while it is still queued makes complete() use the
> uninitialized completion, which crashes the kernel.
> 
> To fix this, return -EINVAL for a release request and leave it in the
> queue, so that the supplicant can still receive it.
> 
> Fixes: d6e290837e50 ("tee: add Qualcomm TEE driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
> ---
>  drivers/tee/qcomtee/user_obj.c | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/drivers/tee/qcomtee/user_obj.c b/drivers/tee/qcomtee/user_obj.c
> index ff424fc364b5..e5efd8a6afb6 100644
> --- a/drivers/tee/qcomtee/user_obj.c
> +++ b/drivers/tee/qcomtee/user_obj.c
> @@ -671,6 +671,11 @@ int qcomtee_user_object_submit(struct tee_context *ctx,
>  	/* See comments for reqs_lock in qcomtee_user_object_select(). */
>  	guard(mutex)(&ctxdata->reqs_lock);
>  
> +	/* RELEASE does not require any response. */
> +	ureq = idr_find(&ctxdata->reqs_idr, req_id);
> +	if (ureq && ureq->op == QCOMTEE_MSG_OBJECT_OP_RELEASE)
> +		return -EINVAL;
> +
>  	ureq = ureq_dequeue(ctxdata, req_id);
>  	if (!ureq)
>  		return -EINVAL;

Thanks for the fix.

I think it would be more consistent with the request state machine to
check for `QCOMTEE_REQ_PROCESSING` in `qcomtee_user_object_submit()`:

	ureq = idr_find(&ctxdata->reqs_idr, req_id);
	if (!ureq || ureq->state != QCOMTEE_REQ_PROCESSING)
		return -EINVAL;

This would also prevent the supplicant from submitting a response to a
request it has not yet picked up.

For this to work, we need to dequeue the RELEASE request before dropping
`reqs_lock` in `qcomtee_user_object_select()`. How about moving the RELEASE
handling into the successful path of `qcomtee_cb_params_from_args()`?

	if (ret >= 0) {
		/* No one is waiting for the response. */
		if (data->op == QCOMTEE_MSG_OBJECT_OP_RELEASE) {
			ureq_dequeue(ctxdata, data->id);
			kfree(ureq);
		}

		data->np = ret;
		return 0;
	}

This way, a RELEASE request in `QCOMTEE_REQ_PROCESSING` state is never
visible to `qcomtee_user_object_submit()`. It also avoids reacquiring
reqs_lock and gets rid of the goto done_request across the scoped_guard()
boundary.

What do you think?

Thanks,
Amir

