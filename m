Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 695D6606A31A
	for <op-tee@archiver.kernel.org>; Fri, 11 Dec 2026 17:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=g4DbIolK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nWRml0j4
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id BF37D50377
	for <op-tee@archiver.kernel.org>; Fri, 11 Dec 2026 17:59:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1797011958;
	bh=H8vA+rdYponVWwelqZHmUu4rfqq+OrsIQ3m+JH1N0UQ=;
	h=Subject:To:In-Reply-To:References:Date:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=g4DbIolKHA27lZ/KQFH7xYYvWLPFZc9dPIycXRdxWed6c4jLj4u+tXXORsfGX4qM7
	 Lwpao2B1pQPfudlgPO+d1Qby4xWsNw2zmx2htYWjswOGg0coaONCa0L+eV8CLLZabb
	 yiUjBtaAtRle17sHHMQPDgvcPY1Zjv6UNFNRExXPVohxFIK+G80msMkdergJqC25m2
	 xHmOsuFjSYwX29MuqgcmT01IWq4CTutIJcHk4V16eR5fjkpa+Qg54/qxErulTJ9fLL
	 ZnMQEk0tv3Y5IzXll9fTNstCaJHfEqIKBU83BfjGskfq3ximEC1d93au0B1KoyUaFc
	 fvbj7vdFEwKlA==
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 2E79C44ED2
	for <op-tee@lists.trustedfirmware.org>; Fri, 11 Dec 2026 17:58:47 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nWRml0j4;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A6880437FD;
	Fri, 11 Dec 2026 17:58:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88CD71F01563;
	Fri, 11 Dec 2026 17:58:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011926;
	bh=dvPvftac+YocATlpJwA8KIO5MGqp4+8vZX6GJfyfyYI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nWRml0j44giFt92FJN9n9MsfOnjDTLSf31PcLm4GksiYy1kFJvQ0aw4NB6egUTN8z
	 GTD012/vIHaTRMUfEwPoNQ1X+k+qtyz3vaGJWbj1n6f+7l/TDd0X0Blp3o4xvwpUUg
	 z5urBd4Kgf0cRHLjv4Q1zTitcG7zEUfiC4SQFCnFB/hx+kF1ry07dGfIt1iZX4xgNo
	 B3Pfzw2JRIBN0g8lWmNHnFF6GrNy6DE6npyAIvQQUrUzlQauI0kOamDwXb1iw27Q3K
	 XE+9rqyPUM6mQk6fcwx0FUfn5bhcIhj07jPbpHOnVjs8vWkJ42LOPxUTKUNsvMicpn
	 6IGP2mMXKvdvQ==
Message-ID: <sashiko-outbox-264194@kernel.org>
Subject: Re: [PATCH v4 5/9] dma-mapping: Introduce lendable-dma-pool
To: "Vincent Donnefort" <vdonnefort@google.com>, catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210175209.224169-6-vdonnefort@google.com>
References: <20261210175209.224169-1-vdonnefort@google.com>
 <20261210175209.224169-6-vdonnefort@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 17:58:45 +0000
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-6.50 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	BAYES_HAM(-3.00)[99.98%];
	SUSPICIOUS_RECIPS(1.50)[];
	DWL_DNSWL_LOW(-1.00)[kernel.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	R_SPF_ALLOW(-0.20)[+ip4:172.234.252.31:c];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	MIME_GOOD(-0.10)[text/plain];
	RCPT_COUNT_TWELVE(0.00)[22];
	REPLYTO_DOM_NEQ_FROM_DOM(0.00)[];
	DKIM_TRACE(0.00)[kernel.org:+];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	REPLYTO_DN_EQ_FROM_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	REPLYTO_DOM_NEQ_TO_DOM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	MISSING_XM_UA(0.00)[];
	DNSWL_BLOCKED(0.00)[100.103.45.18:received,172.234.252.31:from];
	ALIAS_RESOLVED(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	TAGGED_RCPT(0.00)[dt];
	FROM_NO_DN(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	ASN(0.00)[asn:63949, ipnet:172.234.224.0/19, country:SG];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	HAS_REPLYTO(0.00)[sashiko-reviews@lists.linux.dev]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 2E79C44ED2
X-Spamd-Bar: ------
Message-ID-Hash: XFARZWFJJ5OI7NTNP2KXYNRNHN3CBIKH
X-Message-ID-Hash: XFARZWFJJ5OI7NTNP2KXYNRNHN3CBIKH
X-MailFrom: sashiko-bot@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, linux-mm@kvack.org, op-tee@lists.trustedfirmware.org, devicetree@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/XFARZWFJJ5OI7NTNP2KXYNRNHN3CBIKH/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: sashiko-bot--- via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: sashiko-reviews@lists.linux.dev, sashiko-bot@kernel.org
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dma-mapping: lendable-dma-pool bypassed in
  dma_alloc_contiguous()
--

commit 56ced20f64b32bde77c0cbf7dc8c4a91026fb2a9
Author: Vincent Donnefort <vdonnefort@google.com>

dma-mapping: Introduce lendable-dma-pool

This commit adds the "lendable-dma-pool" reserved-memory CMA pool, which
marks its memory range with MEMBLOCK_PTEMAP and delegates pool setup and
device attachment to rmem_cma_ops.

> diff --git a/kernel/dma/lendable.c b/kernel/dma/lendable.c
> new file mode 100644
> index 0000000000000..2e93a0b673c1b
> --- /dev/null
> +++ b/kernel/dma/lendable.c
> @@ -0,0 +1,78 @@

[ ... ]

> +static const struct reserved_mem_ops rmem_lendable_ops =3D {
> +	.node_validate	=3D rmem_lendable_validate,
> +	.node_fixup	=3D rmem_lendable_fixup,
> +	.node_init	=3D rmem_lendable_setup,
> +	.device_init	=3D rmem_lendable_device_init,
> +	.device_release	=3D rmem_lendable_device_release,
> +};
> +
> +RESERVEDMEM_OF_DECLARE(cma_lendable, "lendable-dma-pool", &rmem_lendable=
_ops);

[Severity: Medium]
Does delegating "linux,cma-default" lendable-dma-pool directly to
rmem_cma_ops cause dma_alloc_contiguous() to bypass the MEMBLOCK_PTEMAP
pool?

When configured with "linux,cma-default", rmem_cma_setup() sets
dma_contiguous_default_area while dev->cma_area stays NULL for devices
without "memory-region" (such as OP-TEE's teedev->dev).  Allocations via
dma_alloc_pages() then bypass the default pool in dma_alloc_contiguous():

kernel/dma/contiguous.c:dma_alloc_contiguous() {
	...
	if (dev->cma_area)
		return cma_alloc_aligned(dev->cma_area, size, gfp);
	if (size <=3D PAGE_SIZE)
		return NULL;

#ifdef CONFIG_DMA_NUMA_CMA
	if (nid !=3D NUMA_NO_NODE && !(gfp & (GFP_DMA | GFP_DMA32))) {
		struct cma *cma =3D dma_contiguous_numa_area[nid];
		...
	}
#endif
	if (!dma_contiguous_default_area)
		return NULL;

	return cma_alloc_aligned(dma_contiguous_default_area, size, gfp);
}

Any single-page allocation returns NULL and falls back to normal buddy
memory outside MEMBLOCK_PTEMAP.  With CONFIG_DMA_NUMA_CMA on multi-node
systems, dma_numa_cma_reserve() also creates non-PTEMAP per-node pools
that take precedence over dma_contiguous_default_area.

When can_set_direct_map() is false on arm64, zap_direct_map() rejects
these non-PTEMAP pages with -EFAULT, breaking dynamic memory lending even
when the lendable-dma-pool has free space.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210175209.2241=
69-1-vdonnefort@google.com?part=3D5
