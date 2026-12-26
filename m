Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 583D8606A31F
	for <op-tee@archiver.kernel.org>; Tue, 29 Dec 2026 09:04:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dTCK4XZD
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id B95DE5036C
	for <op-tee@archiver.kernel.org>; Tue, 29 Dec 2026 09:04:37 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dTCK4XZD;
	dkim-atps=neutral
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 4A8FB44FAA
	for <op-tee@lists.trustedfirmware.org>; Sat, 26 Dec 2026 14:45:58 +0000 (UTC)
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ef47a892afso460378f8f.1
        for <op-tee@lists.trustedfirmware.org>; Sat, 26 Dec 2026 06:45:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798296357; x=1798901157; darn=lists.trustedfirmware.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FQa5t4cEdIxiP2ct26XBDV7TV8Au7vdkZcdRKs0fTVM=;
        b=dTCK4XZDkmcL79LZipnec5ALR/C2Bebs0TPdaacRrxuU04ef8zmsKPYj1z+EwtxQPq
         oY/6LPwRmKq/Zo5+M9hL613NlRudG4JCm4PL0Cr1JS0atn2I0NTazHEVp1hhLjXC2Kpj
         B78m25lO3XkZbVYIeL5AsIu1LUtxJMAc+9+uT3x5wrg819DvxehtGhgILRkOd8mf9MXy
         FYV3um/DNF28GnlBsHdi4pHRRNDJPkiIEYnEtXOb1YUFGXiYB4qAkQSloX+DsTAR9Chd
         1W/NKHf3KJsBMa06zZrnem1EKVOJjBUwkGpYE1+oemQ8oAR2PdYTf25rZ3L+3JLBDpCA
         nXfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798296357; x=1798901157;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FQa5t4cEdIxiP2ct26XBDV7TV8Au7vdkZcdRKs0fTVM=;
        b=qGpHhGmiL4AJD6bF0M3z8czu0NWRI7pNkjeTwGEmMmQUpwsCSgJaYiiboIZbjihezb
         q/jJc8bdGZdhrA4Xsauer4DROAx4SU2Uwi5asXbnOKjmNBo7uHgC/p3qzVxsgQ8FBad6
         I86B3U+2oJ83vYtl4vzV/EOBzhJXe4Ugl9X35fD/iLMsp+AKe+CbGbmXXltt0j1Qrg/B
         8KUIM95skXQD/FZqoJF/SiCWKvRapxiKwvvAhOwK/MEAPciSPmULv9ZCp521W3hXhe9k
         KadAerYvRxydBwwQlOhUT18yrNPbRpnXETuNEfp71Z0RTbPgO+jVQRei7gAIxImYMj/s
         m5ww==
X-Forwarded-Encrypted: i=1; AL+hErE8g2Ldo0Lm4uc67NPrCzo2h8/ql+dTudKQHvz2IidZHAb3tuQrL32KYnpO085/0JR+QxK1cK8=@lists.trustedfirmware.org
X-Gm-Message-State: AB4q+uGvb+yydet6QydXu+V1ZcpbIiHpid0FCSgUa3/iblnUUQmPW980
	UspIjYBPTxIt7bxD2iVDQ3ukuwXk1q6EuiQeHp2WAwY0xHUN/IkWZWsM
X-Gm-Gg: AZFdTZcpw6vxRuQjAZZACbOyYmpzhvztjvQZ2qeoOjrhAWDskO6tzUvNOGZwZeepARD
	VHakw8CggHLs33/o1D89Vb7d+3WXCtd3bO8JH3kp1ktcAPqiqgny7o0j9iZ6qNrG1rsSdG5XTUN
	B4sEFJ/NoIVgzAse1YwrOfRLuqzn5fZwoSAU6QgBcCsRM+9q2xprnzsJNqf184H2cUkzBHsPXhz
	4pjs/GWDnBRVqm/gfeUtEpvkoCEhc86ema6EGrougkPxvcZz43V0AGEkBI4chYgRZBCaVML2k2b
	nHkcOPAotkUyAMRD1Gp6tdkkHkED/2J4SosTgt4ebvryFQkm1NJl2/NwQpxoWAYd+DVHNkLY1J4
	UC+GYv1I6m87DJbPM4nfoNp9qtmbjQ/v4PtBv6N1UW21COcjzKuWlxAkCbL9hRFoimFHTzT4XeM
	q9MGgHop8PJnQtW9tYQlHxQFmH0PX5qMsbSKHzj7ckWPQ5PqxIX/i4Zm2i2UpH+zZXefLGGEC9n
	2KT0pijxAvc4/Pju4vFGDcLwsD+CRGeY79CvjWOUl0AFmVYXMpXlfTsnC1E0ClQjdbN9O+ZeW7A
	JrS7o7wJ+fUvmKYhvmT3xjBKfSN2oHAIoVIzsnegVKaE1Rns94Cc6h31/XrhAcx7WXTCnR+8COz
	RgHFQYrULJKqYbl2nrYJTWEpw4Ei8razE1nQ=
X-Received: by 2002:a05:6000:4559:b0:4f1:4a84:2964 with SMTP id ffacd0b85a97d-4f14a8431d2mr11960461f8f.2.1798296356973;
        Sat, 26 Dec 2026 06:45:56 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef405b942dsm51276410f8f.20.2026.12.26.06.45.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 06:45:56 -0800 (PST)
Message-ID: <22194e12-6ba8-4330-b73e-81ebcbf4b6ba@gmail.com>
Date: Sat, 26 Dec 2026 16:45:55 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC] tee: qcomtee: Allow shared memory above
 MAX_PAGE_ORDER
To: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
 Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>
References: <20261222-fix-qcomtee-contig-v1-1-9714b986324d@gmail.com>
 <09f650ef-31de-4e02-abeb-67216f6cfcae@oss.qualcomm.com>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <09f650ef-31de-4e02-abeb-67216f6cfcae@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-4.00 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	R_SPF_ALLOW(-0.20)[+ip4:209.85.128.0/17];
	R_DKIM_ALLOW(-0.20)[gmail.com:s=20260707];
	MIME_GOOD(-0.10)[text/plain];
	ASN(0.00)[asn:15169, ipnet:209.85.128.0/17, country:US];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_FROM(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FREEMAIL_ENVFROM(0.00)[gmail.com];
	FROM_EQ_ENVFROM(0.00)[];
	RWL_MAILSPIKE_POSSIBLE(0.00)[209.85.221.49:from];
	RCPT_COUNT_FIVE(0.00)[6];
	DNSWL_BLOCKED(0.00)[2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3:received,209.85.221.49:from];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_HAS_DN(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	NEURAL_HAM(-0.00)[-0.937];
	RCVD_TLS_LAST(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	DKIM_TRACE(0.00)[gmail.com:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 4A8FB44FAA
X-Spamd-Bar: ---
X-MailFrom: andreilucianbogza@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0
Message-ID-Hash: ZZ3EUDHTK3YGQ3ZKRNPV7N4PFAKN37YN
X-Message-ID-Hash: ZZ3EUDHTK3YGQ3ZKRNPV7N4PFAKN37YN
X-Mailman-Approved-At: Tue, 29 Dec 2026 09:00:08 +0000
CC: linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/ZZ3EUDHTK3YGQ3ZKRNPV7N4PFAKN37YN/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Amir,

Thanks for the detailed review.

> Since the allocation size is controlled by userspace through
> TEE_IOC_SHM_ALLOC, we would be exposing potentially expensive memory
> isolation and migration operations to any client with access to the TEE
> device.

I understand. I'll drop alloc_contig_pages().

> I would be inclined to use a CMA-backed allocation for large buffers.

Here is what I have in mind for v2:

- Buffers up to MAX_PAGE_ORDER stay on tee_dyn_shm_alloc_helper().
- Larger ones come from a dedicated CMA region. There is no fallback, not
  even to the default CMA area: without a region, or when it is full,
  the allocation fails with -ENOMEM.
- The region is a reusable reserved-memory node, so each board picks the
  size and the memory stays usable for movable pages when idle.

As you noted, CMA already resets the KASAN tags, so qcomtee wouldn't have
to.

What I haven't settled is where to describe the region. The qcomtee
device has no DT node, so the scm node looks like the natural place, but
it is not a drop-in: the binding only allows memory-region there on
sa8255p and sa8775p, and qcom_scm takes the first entry for its own pool.
So I would add a named entry for qcomtee, allow it on the other
platforms, and make sure qcom_scm doesn't pick it up.

The default CMA area would avoid all that, but it is shared with other
drivers and wouldn't give the upper bound you mentioned.

> I think this is worth exploring further, although it would require
> additional changes to the TEE subsystem.

I'd leave the dma-buf support for later, as a separate change. The CMA
pool would already fix TEE_IOC_SHM_ALLOC for existing user space.

Does this look reasonable to you, especially the region on the scm node?
If so, I'll prepare v2.

Thanks,
Andrei
