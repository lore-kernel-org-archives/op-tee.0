Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C608C606A31A
	for <op-tee@archiver.kernel.org>; Thu, 24 Dec 2026 06:52:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z4BNsHvE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WoJUzaGj
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 2095650373
	for <op-tee@archiver.kernel.org>; Thu, 24 Dec 2026 06:52:12 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z4BNsHvE;
	dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WoJUzaGj;
	dkim-atps=neutral
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id BCC0344ED8
	for <op-tee@lists.trustedfirmware.org>; Thu, 24 Dec 2026 06:52:05 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SNiX1696252
	for <op-tee@lists.trustedfirmware.org>; Thu, 24 Dec 2026 06:52:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0hlcTTRVTiLjht+tkS1BYk9zgkbh6lqo//NzF04RLMU=; b=Z4BNsHvEjCpFkMnL
	i6UsqG04oEfZaPm6JtCVA3PXPqmuEXOBgR0ESuc8D0jXgQD5siZTPjelleKzqNqA
	XJDZwWY4x6omdf99pyIaHl4LfyjmKU1XPB0kwv+zoZrltAk9V0ypJbusl5Z4P12r
	289HPIuBXF5kuxKjMUXIPrXED19iZtqm2Bg9Io7RRDkBNqCt+kxuGWaQbydgte4x
	mInqnB9GkDqBi+5g7W17zHcXP54eXVAhZK202aUDNNGlj0yu0hdxxDCJddxhoiZS
	HaaFT4YBcTwBPIJEBPODLuitMsbb5D76PhSKqGQETIYfFn12Rmo4+GW7ZlfhGhE3
	9a8K1g==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrb3yumfk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <op-tee@lists.trustedfirmware.org>; Thu, 24 Dec 2026 06:52:04 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so3041900a12.2
        for <op-tee@lists.trustedfirmware.org>; Wed, 23 Dec 2026 22:52:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798095124; x=1798699924; darn=lists.trustedfirmware.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0hlcTTRVTiLjht+tkS1BYk9zgkbh6lqo//NzF04RLMU=;
        b=WoJUzaGjy+R+ALJXCvCDei4j9vq09JGw9JRcp41jNbHoYyJe+TkwRCEYqZJr1wdgAR
         OKDrzMGw47mw9KXgYiO+LF2YgllEjMqPMZ3ULttMnLa9RWqbJcBf30RMylHp0DCj9Lr0
         cxgTH72lMNHtMNFL75rBK6rtPkEa7dX8kehOAlfqFWEvMQdljUWRHdohM40WIGSh7Eb5
         xeG6EY7p3dhnt/JTWiGBSlLXQc3LKjWvtRv6EiKBnfmhoZwtycLxK8R2ecvToaqmojNa
         I8T02OpL6tRnoR6dqZAR4H/fd1nYWdEJ/DayaaUKYVSvLqZhfMAmPk8Es56iaYoUsyST
         C6TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798095124; x=1798699924;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0hlcTTRVTiLjht+tkS1BYk9zgkbh6lqo//NzF04RLMU=;
        b=SXUOjmwxCnUuLz1+Pn77iOPzX1LgwOOlT3Vz16HTmczCo47W4YjZLWit3sB6aYzOo7
         4JPjbA8Ct3AJKktsNMVVhZAEOio+Z7E0E3nkBHIas0XKc0mpe2tbBD4c927wIbg0DDJS
         7+zizSp3+F2WawyuiAkbbSIqDSqlk2LDMAZrtSpK9nFPG4Z8VNkcVYvOa9sPkixqhnFW
         vx6rDK4kgyWebQbjQ6PoWNDj/hJLNHdVJMPPK52dPiixhIzWYroPu00Ok4VOyhut2a4v
         rpQ5uRiI3r4dDzjaGmWQLOvYKRFmiU+Memt5RVVB31/E/+X35dpDBBYlTLv0G26kaxEn
         RPqQ==
X-Forwarded-Encrypted: i=1; AL+hErGv/flFeZ2Ycd3QmqSaMuGIsIWhp+0qcjsoZMqfzVS7j+Nr2zxqxBGZYwFXJs0RBQ7l1y+Yotw=@lists.trustedfirmware.org
X-Gm-Message-State: AB4q+uEL6dJcbY8epqwN1HZFgMnwPJkh6g97ZavnWxiqN7IKfDFbEtMm
	6gb3LoLjmSnLvvDvXyev0W1LO0jFne/NOQdETrPUhrDXl4QCUHSf1DYjQd6f8qzdVj7s0+KTBkb
	KIbVdcSYCvpJRjGpdU/t8CWTYN5oUZvT3KP7ZBrYWeV1lM0w5+cySgp0rI5uzAJGM4PJSjxw=
X-Gm-Gg: AZFdTZex4BgXaQ9fwNg93AjUXiCsqGukreiOq3vH1yTLzsxJ6iijMuD/Rvn5zU6Vi3u
	ewUfajr22tK1PxjL9LwPI6cHq25rvirNZT8T0jqeUC3DgKhWdjN0fvyye29o0sMVX9larEQRj1F
	G3ZXwZSfL8c29Nk1s2dzaA90Y9vw2NtGl/FSkHUScMlCcWcPnV3LbGJStQITOR6a0ZS2cBhd6Vk
	hSRNxDQmw/dAYQ55jkjkTOiqxm0+JWqhd1VHVWv4X3EpRN8pCoefytK7FgZwkxqG/WsJD9zhxdS
	Ph6eaA33tn8qQhaURMcPWPA6YJeGw4BoR81y7rPXBSKq6ggnu3VFh4iT/6LFy1mYoE13jfO6AKy
	2Cl8jDlnBjGO5yhQz4l7ChWofuFmKiByylp/LcWKLfDY6Tfwr9jpVPAd8p/Tj3DvjwWQo6D8RpW
	SLJUfclbj8XEXQSrZQDg==
X-Received: by 2002:a05:6a20:258e:b0:426:56f3:924 with SMTP id adf61e73a8af0-430df0dc6bemr6840621637.16.1798095123575;
        Wed, 23 Dec 2026 22:52:03 -0800 (PST)
X-Received: by 2002:a05:6a20:258e:b0:426:56f3:924 with SMTP id adf61e73a8af0-430df0dc6bemr6840602637.16.1798095123055;
        Wed, 23 Dec 2026 22:52:03 -0800 (PST)
Received: from [192.168.1.86] ([206.83.119.138])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce457d9a571sm2769527a12.24.2026.12.23.22.52.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 22:52:02 -0800 (PST)
Message-ID: <09f650ef-31de-4e02-abeb-67216f6cfcae@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 17:51:58 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC] tee: qcomtee: Allow shared memory above
 MAX_PAGE_ORDER
To: andreilucianbogza@gmail.com, Jens Wiklander <jenswi@kernel.org>,
        Sumit Garg <sumit.garg@kernel.org>
References: <20261222-fix-qcomtee-contig-v1-1-9714b986324d@gmail.com>
Content-Language: en-US
From: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
In-Reply-To: <20261222-fix-qcomtee-contig-v1-1-9714b986324d@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: QrqNhFizFNUzhA13n0CxLNBH25BKui9W
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfXwE1Ylo8MvEZH
 gOjiqNA46KMaTbjFarZZe+/+kqjpWOO28B+fbB9CJsGzYUcHs1g72QKNN6PSuSAawTQ2LC4xIjh
 7nkXJGxKOI3axnBFhcGNyvqyIOQbCHs/HuszxOnEnhgSwXQf5Mfe7d5Jzc+cfCCDBqHiwUOM/YR
 UaNUqcdF+0JFAH2BXsgupQY/5Hp/hRTpaiRhzWSFSL6hq03NbEDod+wabpcyLMlEzBVTjRJ9qNy
 hA/X1fsEp+JikPHsveHBrjLcH9JsxG0IxJyn9RY5/MNm0qIsW+anaiVn9naXhbM6krzPiwPOkdQ
 R2KYQcEA7cBqqVJq9c4WDmX3DZnFWWdzV0uDj4lWCu5Ev+e7rJRpwwbyudE4Hk9FoJaemuMLljD
 Q1ra1kHXfLzUIsc6ej/4omDONFe6ohr6Lib8MVUefkek9K+6LJYNe8HisbBwDfbJwawjgSeoe+t
 ittVfHbRAIS12KXdSVA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfX1GjPoVHB+UqL
 nSoYMJ7LIy6D0o9GBkhwz6IXzJ59a2NMIUbxqEpiCohYqcN4zufkaTWa7ODqEEygrNxZp5r8FBn
 Yk1m7JI/0HY/vDJD/smMMKYCIFu56mg=
X-Proofpoint-ORIG-GUID: QrqNhFizFNUzhA13n0CxLNBH25BKui9W
X-Authority-Analysis: v=2.4 cv=c78+0h9l c=1 sm=1 tr=0 ts=6b2cc114 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=NdTpQO5ApKOM4O3wbf9vZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=6zdrDzREYv1hsYIC3GUA:9
 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240027
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-6.00 / 15.00];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[qualcomm.com:dkim];
	DMARC_POLICY_ALLOW(-0.50)[oss.qualcomm.com,none];
	R_DKIM_ALLOW(-0.20)[qualcomm.com:s=qcppdkim1,oss.qualcomm.com:s=google];
	R_SPF_ALLOW(-0.20)[+ip4:205.220.168.131];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	ASN(0.00)[asn:26211, ipnet:205.220.168.0/24, country:US];
	FREEMAIL_TO(0.00)[gmail.com,kernel.org];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-0.969];
	RCVD_COUNT_THREE(0.00)[4];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[6];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	DNSWL_BLOCKED(0.00)[205.220.168.131:from,209.85.215.199:received];
	RCVD_TLS_LAST(0.00)[];
	DKIM_TRACE(0.00)[qualcomm.com:+,oss.qualcomm.com:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: BCC0344ED8
X-Spamd-Bar: ------
Message-ID-Hash: OVCC42XDDGV2NUOBFG5DUTHHZGJRWQ2T
X-Message-ID-Hash: OVCC42XDDGV2NUOBFG5DUTHHZGJRWQ2T
X-MailFrom: amirreza.zarrabi@oss.qualcomm.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/OVCC42XDDGV2NUOBFG5DUTHHZGJRWQ2T/>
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

Hi Andrei-Lucian,

Thanks for the patch.

This is a known limitation of the current qcomtee shared memory allocation path.
Some trusted applications are considerably larger than what the buddy
allocator can accommodate.

On 12/23/2026 3:39 AM, Andrei-Lucian Bogza via B4 Relay wrote:
> From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
> 
> QTEE takes a memory object as one physically contiguous range, which the
> driver registers as an SHM bridge. TEE_IOC_SHM_ALLOC buffers therefore
> come from tee_dyn_shm_alloc_helper() and alloc_pages_exact(), which
> cannot serve anything above MAX_PAGE_ORDER, 4 MiB with 4K pages.
> 
> The QSEECom compatible app loader takes the whole trusted application
> image in one memory object, so an application larger than that cannot be
> loaded: the allocation fails with -ENOMEM.
> 
> Take buffers above MAX_PAGE_ORDER from alloc_contig_pages(). Smaller
> buffers keep the page allocator path. Without CONFIG_CONTIG_ALLOC the
> large request still fails with -ENOMEM, as before.
> 
> Signed-off-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
> ---
> A trusted application larger than 4 MiB cannot be loaded through the
> qcomtee driver: the QSEECom compatible app loader wants the whole image
> in one memory object, and TEE_IOC_SHM_ALLOC cannot allocate more than
> MAX_PAGE_ORDER. The fingerprint application of the Motorola Edge 50 Pro
> (SM7550) is 15 MB.


I have a few concerns about using `alloc_contig_pages()` here.
This seems to be a ''fairly specialized API'', and looking at its existing
users in the kernel, I couldn't find another driver exposing it directly
to userspace through an ioctl which does not seem safe.

Since the allocation size is controlled by userspace through
TEE_IOC_SHM_ALLOC, we would be exposing potentially expensive memory
isolation and migration operations to any client with access to the TEE
device. I would be reluctant to expose such functionality without
appropriate safeguards.

I think we would need an upper bound on the allocation size to limit
the cost of individual requests. However, it is unclear to me how we
would determine a reasonable upper bound, given that TA image sizes can
vary across applications and platforms. Introducing an arbitrary limit
could simply move the problem you are trying to solve to a higher
threshold.

I am also concerned about allocation reliability. As physical memory
becomes fragmented, even a single unmovable page within a candidate range
can prevent that range from being allocated. Consequently, allocating a
sufficiently large contiguous buffer may become difficult despite having
plenty of free memory available. That said, the TA loader should be
prepared to handle -ENOMEM regardless of the allocation strategy we
choose.

Regarding memory accounting, I agree with your comment in the thread that
the existing allocation path is also unaccounted. However, looking at
`__alloc_contig_verify_gfp_mask()`, __GFP_ACCOUNT is currently unsupported by
`alloc_contig_pages()`, which makes addressing this more complicated.

> 
> This patch takes such buffers from alloc_contig_pages(). It works on the
> phone, but I am not sure it is the allocator you want, hence the RFC.
> The questions I have:
> 
> 1. alloc_contig_pages() can fail once memory is fragmented. For an
>    application loaded at boot that has not been a problem here, but it
>    is not a guarantee. Is that acceptable, or should large buffers come
>    from a reserved CMA region?
> 

I would be inclined to use a CMA-backed allocation for large buffers.
A dedicated CMA region would mitigate some of the fragmentation concerns
and provide an upper bound on the total amount of memory allocated through
this path, assuming there is no fallback to the general allocator.

Regarding the KASAN tagging issue raised in this thread, I noticed
that `alloc_contig_pages()` supports __GFP_SKIP_KASAN, which is also
used by KFENCE. However, this flag is only effective with
CONFIG_KASAN_HW_TAGS, so it would still leave the issue with
CONFIG_KASAN_SW_TAGS unresolved.

CMA already handles this internally as well. I am wondering
whether qcomtee should be responsible for handling KASAN tags itself,
or whether this is something that should be addressed at the
allocator level.

> 2. Should this be in tee_dyn_shm_alloc_helper() instead of the qcomtee
>    pool, so that other users of the helper get it too?
> 

I would defer to Jens and Sumit on this. However, I think we should first
establish whether `alloc_contig_pages()` is an appropriate API for this
use case before considering extending the generic helper.

> 3. Or should user space allocate the buffer from a CMA dma-heap and pass
>    it with TEE_IOC_SHM_REGISTER_FD? As far as I can see that does not
>    work for qcomtee today: a memory object needs shm->paddr, which
>    tee_shm_register_fd() only fills in for the TEE's own heaps.
> 

We have previously discussed this on the OP-TEE mailing list [1],
specifically in the context of qcomtee and the limitations of the current
shared memory allocator.

One option we considered was to allocate a DMA-BUF from a suitable DMA heap,
mmap() it into userspace and register the resulting virtual address through
TEE_IOC_SHM_REGISTER. However, there are limitations with this approach,
including the lifetime of the underlying DMA-BUF when QTEE retains a reference
beyond the invocation.

We also discussed extending `tee_shm_register_fd()` to support DMA-BUFs
allocated from regular DMA heaps. This would allow userspace to select the
appropriate heap and the TEE subsystem to retain a reference to the DMA-BUF
for the lifetime of the shared memory object. For qcomtee, we would also need
to ensure that the underlying memory is physically contiguous and suitable
for sharing with QTEE.

I think this is worth exploring further, although it would require additional
changes to the TEE subsystem.

[1] https://lore.kernel.org/op-tee/75d61a22-7c36-434a-a9f2-80533090e072@oss.qualcomm.com/

Thanks,
Amir

> For reference, this is what I found in the sources Motorola published
> for this phone (release U2UM34.27-38-5: kernel, device tree and the
> securemsm drivers). The device tree reserves two reusable CMA regions,
> 24 MiB and 32 MiB, and exposes them as the "qcom,qseecom" and
> "qcom,qseecom-ta" dma-heaps. The qseecom driver takes the application
> image as a dma-buf fd from user space. The in-kernel loader in smcinvoke
> takes its buffer from the SHM bridge pool, which is 4 MiB by default.
> That looks like option 3 with a reserved region, although I cannot see
> which heap the closed user space actually uses.
> 
> A request above MAX_PAGE_ORDER currently also triggers the page
> allocator warning; that is addressed separately in [1].
> 
> Tested on a Motorola Edge 50 Pro with v7.4-rc5 plus SM7550 support that
> is not upstream yet: the 15 MB application loads through
> TEE_IOC_SHM_ALLOC and the app loader, and fingerprint unlock works.
> Built with W=1, with and without CONFIG_CONTIG_ALLOC.
> 
> The patch and this text were written with the help of an AI coding
> assistant (Claude, from Anthropic). I reviewed and tested them.
> 
> [1] https://lore.kernel.org/r/20261026150345.284404-1-g.osokin@auroraos.dev
> ---
>  drivers/tee/qcomtee/shm.c | 59 ++++++++++++++++++++++++++++++++++++++++++++++-
>  1 file changed, 58 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/tee/qcomtee/shm.c b/drivers/tee/qcomtee/shm.c
> index b67909ef3f46..e0ba6e084da6 100644
> --- a/drivers/tee/qcomtee/shm.c
> +++ b/drivers/tee/qcomtee/shm.c
> @@ -114,15 +114,72 @@ static int qcomtee_shm_unregister(struct tee_context *ctx, struct tee_shm *shm)
>  	return 0;
>  }
>  
> +/*
> + * QTEE takes a memory object as one physically contiguous range. A buffer
> + * above MAX_PAGE_ORDER, e.g. a trusted application image passed to an app
> + * loader, cannot come from the page allocator, so take it from the
> + * contiguous memory allocator.
> + */
> +#ifdef CONFIG_CONTIG_ALLOC
> +static int qcomtee_shm_alloc_contig(struct tee_shm *shm, size_t size)
> +{
> +	unsigned long nr_pages = PFN_UP(size);
> +	struct page *page;
> +	int ret;
> +
> +	page = alloc_contig_pages(nr_pages, GFP_KERNEL | __GFP_NOWARN,
> +				  numa_node_id(), NULL);
> +	if (!page)
> +		return -ENOMEM;
> +
> +	shm->kaddr = page_address(page);
> +	shm->paddr = page_to_phys(page);
> +	shm->size = nr_pages * PAGE_SIZE;
> +	memset(shm->kaddr, 0, shm->size);
> +
> +	ret = qcomtee_shm_register(shm->ctx, shm, NULL, nr_pages,
> +				   (unsigned long)shm->kaddr);
> +	if (ret) {
> +		free_contig_range(page_to_pfn(page), nr_pages);
> +		shm->kaddr = NULL;
> +	}
> +
> +	return ret;
> +}
> +
> +static void qcomtee_shm_free_contig(struct tee_shm *shm)
> +{
> +	qcomtee_shm_unregister(shm->ctx, shm);
> +	free_contig_range(PHYS_PFN(shm->paddr), PFN_DOWN(shm->size));
> +	shm->kaddr = NULL;
> +}
> +#else
> +static int qcomtee_shm_alloc_contig(struct tee_shm *shm, size_t size)
> +{
> +	return -ENOMEM;
> +}
> +
> +static void qcomtee_shm_free_contig(struct tee_shm *shm)
> +{
> +}
> +#endif
> +
>  static int pool_op_alloc(struct tee_shm_pool *pool, struct tee_shm *shm,
>  			 size_t size, size_t align)
>  {
> +	if (get_order(size) > MAX_PAGE_ORDER)
> +		return qcomtee_shm_alloc_contig(shm, size);
> +
>  	return tee_dyn_shm_alloc_helper(shm, size, align, qcomtee_shm_register);
>  }
>  
>  static void pool_op_free(struct tee_shm_pool *pool, struct tee_shm *shm)
>  {
> -	tee_dyn_shm_free_helper(shm, qcomtee_shm_unregister);
> +	/* shm->size is the request rounded up to a page: the same order. */
> +	if (get_order(shm->size) > MAX_PAGE_ORDER)
> +		qcomtee_shm_free_contig(shm);
> +	else
> +		tee_dyn_shm_free_helper(shm, qcomtee_shm_unregister);
>  }
>  
>  static void pool_op_destroy_pool(struct tee_shm_pool *pool)
> 
> ---
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> change-id: 20261220-fix-qcomtee-contig-72e8630449c1
> 
> Best regards,
> --  
> Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
> 
> 

