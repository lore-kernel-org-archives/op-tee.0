Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 975AA606A330
	for <op-tee@archiver.kernel.org>; Fri, 11 Dec 2026 18:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=Q/XTOqX5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aWJNe7fk
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id D94A04546A
	for <op-tee@archiver.kernel.org>; Fri, 11 Dec 2026 18:00:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1797012017;
	bh=ulf43XWCBmrf4zFE/ZnQVCTtLGhAOvwCNvFWc4YB/u0=;
	h=Subject:To:In-Reply-To:References:Date:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=Q/XTOqX5/tGyOTWMSmrlBL8+FHwAfu8jjVKQgPnMEo2TOGbIi0sm6I79Je89KRX7p
	 x0/l1ALqGXrD2uwNAymqbWx7v1IY4gxU3s0gWytAD+nck3gMXm1Elk0cBX7c53gHwx
	 EL3wLZIUuMJlVQG6ZXrGb0e15ZyP4zvUoYerA1UE0cP2rIFsGP2zou0dNUKtlayXYa
	 htllq0s7G1xZ+hz3R4c0nOeBLG3AfIAM4vqjCB8Syqkp72ku5Gr5SzBqT2XoSlNU2M
	 dpzd8Fy9PkdDU6t2QwTCFR1ie2fvpeo2fNT46LHTIDKfL/xEi/tYi3HI3xWMzLFfP+
	 1NaPazlFDPMIg==
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id A161E50378
	for <op-tee@lists.trustedfirmware.org>; Fri, 11 Dec 2026 17:58:50 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aWJNe7fk;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D1C0E6127D;
	Fri, 11 Dec 2026 17:58:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E5D71F01562;
	Fri, 11 Dec 2026 17:58:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011929;
	bh=x3hmLGJB7gjbVgraxxVyjWOaP/MEzYhY5I9xTuN3fYM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aWJNe7fkwZTiFZSny+WIoOjzokF8VAVycS6tMRehEu+yatY/rFhnJJRaXNYerC4TD
	 iNyKwKyUkF73nkJasrhab3wek+QYE1TFHj4GzTNGBRaW9/EYUjK4Xa23iebBTEoXqq
	 05HfCMUzZW+PWP+N+YsESELS12eKZLuZ3jj3ujCgj7SmWcuF25npwc6SQS4tXonfsK
	 SQ1zZbSYkzA72FVXfcGuY1yGtfz9+egVVl83d9be8TgrrNk1XZko5eg1QOcueZbAhy
	 8gLMWsrONMKZrEt8bJwmcXwS1vLyaTuqEC745sVJDoIHCJT0o3gpx48/wcrbV/zxQa
	 gAErZBpsFtZnA==
Message-ID: <sashiko-outbox-264198@kernel.org>
Subject: Re: [PATCH v4 9/9] optee: Unmap dynamic protected memory from
 direct map
To: "Vincent Donnefort" <vdonnefort@google.com>, catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210175209.224169-10-vdonnefort@google.com>
References: <20261210175209.224169-1-vdonnefort@google.com>
 <20261210175209.224169-10-vdonnefort@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 17:58:48 +0000
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-6.50 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	DWL_DNSWL_LOW(-1.00)[kernel.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	R_SPF_ALLOW(-0.20)[+ip4:172.105.4.254:c];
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
	DNSWL_BLOCKED(0.00)[100.103.45.18:received,172.105.4.254:from];
	ALIAS_RESOLVED(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	TAGGED_RCPT(0.00)[dt];
	FROM_NO_DN(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	ASN(0.00)[asn:63949, ipnet:172.105.0.0/19, country:SG];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	HAS_REPLYTO(0.00)[sashiko-reviews@lists.linux.dev]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: A161E50378
X-Spamd-Bar: ------
Message-ID-Hash: 5VKBDSGE7Q2UBYURLRQEZJZLMZ7KEXYO
X-Message-ID-Hash: 5VKBDSGE7Q2UBYURLRQEZJZLMZ7KEXYO
X-MailFrom: sashiko-bot@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, linux-mm@kvack.org, op-tee@lists.trustedfirmware.org, devicetree@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/5VKBDSGE7Q2UBYURLRQEZJZLMZ7KEXYO/>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] optee: tee_shm_put() frees direct-map-zapped pages on
  reclaim_protmem() error
- [Medium] optee: init_dyn_protmem() restores direct map after failed
  FFA reclaim
- [Medium] optee: missing teedev->dev CMA area breaks lendable-dma-pool
  with -EFAULT
--

commit 26c476b0775633989564656ac98d1579986148dc
Author: Vincent Donnefort <vdonnefort@google.com>

optee: Unmap dynamic protected memory from direct map

This patch unmaps dynamically allocated OP-TEE protected memory from the
kernel direct map before lending it to secure world and restores the
mapping upon reclaim.

> diff --git a/drivers/tee/optee/protmem.c b/drivers/tee/optee/protmem.c
> index bf2c678108df4..b6f698e254213 100644
> --- a/drivers/tee/optee/protmem.c
> +++ b/drivers/tee/optee/protmem.c

[ ... ]

> @@ -32,6 +34,33 @@ to_protmem_dyn_pool(struct tee_protmem_pool *pool)
>  	return container_of(pool, struct optee_protmem_dyn_pool, pool);
>  }
> =20
> +static int zap_direct_map_dyn_protmem(struct optee_protmem_dyn_pool *rp)
> +{
> +	int ret;
> +
> +	ret =3D zap_direct_map(phys_to_page(rp->protmem->paddr),
> +			     rp->protmem->size >> PAGE_SHIFT);
> +	if (ret && ret !=3D -ENODEV)
> +		return ret;
> +
> +	rp->unmapped =3D !ret;
> +
> +	return 0;
> +}

[Severity: Medium]
Can zap_direct_map_dyn_protmem() fail with -EFAULT when a platform uses
lendable-dma-pool?

tee_shm_alloc_dma_mem() allocates pages on &teedev->dev, which
optee_ffa_probe() and optee_probe() create with a NULL parent and never
bind to a reserved-memory CMA pool, leaving dev->cma_area NULL.

Because dev->cma_area is NULL, per-device lendable-dma-pool nodes cannot
back these allocations, and single-page pools (size <=3D PAGE_SIZE) bypass
dma_contiguous_default_area in dma_alloc_contiguous() and fall back to
normal buddy RAM.

When can_set_direct_map() is false and any MEMBLOCK_PTEMAP region exists
globally, zap_direct_map() returns -EFAULT instead of -ENODEV for pages
outside ptemap_ranges, failing pool initialization.

This also breaks EL2-hypervisor platforms that previously relied on
-ENODEV if any unrelated device defines a lendable-dma-pool, and
surfaces -EFAULT instead of -ENOMEM on default CMA exhaustion.

[ ... ]

>  	rc =3D rp->optee->ops->lend_protmem(rp->optee, rp->protmem,
>  					  rp->mem_attrs,
>  					  rp->mem_attr_count, rp->use_case);
>  	if (rc)
> -		goto err_put_shm;
> +		goto err_restore_direct_map;

[Severity: Medium]
Is it safe to jump to err_restore_direct_map on every lend_protmem()
failure?

In optee_ffa_lend_protmem(), if do_call_lend_protmem() or
optee_shm_add_ffa_handle() fails after mem_ops->memory_lend() has
transferred ownership to secure world, the unwind path calls
mem_ops->memory_reclaim() and ignores its return value.

If that reclaim fails, init_dyn_protmem() cannot tell that the pages are
still lent and calls restore_direct_map(), which re-establishes cacheable
direct-map PTEs and runs dcache_inval_poc() on secure-world memory before
tee_shm_put() frees the pages, risking an external abort or SError.

[ ... ]

> @@ -75,7 +100,12 @@ static int init_dyn_protmem(struct optee_protmem_dyn_=
pool *rp)
>  	gen_pool_destroy(rp->gen_pool);
>  	rp->gen_pool =3D NULL;
>  err_reclaim:
> -	rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem);
> +	if (rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem)) {
> +		rp->unmapped =3D false;
> +		goto err_put_shm;
> +	}
> +err_restore_direct_map:
> +	restore_direct_map_dyn_protmem(rp);
>  err_put_shm:
>  	tee_shm_put(rp->protmem);
>  err_null_protmem:

[ ... ]

> @@ -111,7 +141,10 @@ static void release_dyn_protmem(struct optee_protmem=
_dyn_pool *rp)
>  	gen_pool_destroy(rp->gen_pool);
>  	rp->gen_pool =3D NULL;
> =20
> -	rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem);
> +	if (!rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem))
> +		restore_direct_map_dyn_protmem(rp);
> +	else
> +		rp->unmapped =3D false;
>  	rp->protmem->flags &=3D ~TEE_SHM_DYNAMIC;
> =20
>  	WARN(refcount_read(&rp->protmem->refcount) !=3D 1, "Unexpected refcount=
");

[Severity: High]
Does calling tee_shm_put(rp->protmem) after a failed reclaim_protmem()
free pages whose direct-map PTEs are still invalid?

Both init_dyn_protmem() (at err_reclaim) and release_dyn_protmem() skip
restore_direct_map_dyn_protmem() when reclaim_protmem() fails, leaving
the pages unmapped in the direct map and still lent to secure world, yet
still pass rp->protmem to tee_shm_put() -> dma_free_pages().

With init_on_free, page poisoning, or hardware-tag KASAN enabled,
__free_pages_prepare() immediately dereferences the invalid direct-map
PTEs and panics; without them, the next allocation reusing those pages
(such as memset() in dma_direct_alloc_pages()) faults on the invalid PTEs.

Like dma_direct_free_pages() when dma_set_encrypted() fails, pages whose
direct mapping cannot be restored after a failed reclaim need to be
leaked rather than returned to the allocator.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210175209.2241=
69-1-vdonnefort@google.com?part=3D9
