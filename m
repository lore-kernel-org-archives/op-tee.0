Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B05F606A32D
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 10:53:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=am+7jrKp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NIWIihC6
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 6D5CA503A2
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 10:53:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1797591234;
	bh=EQYVwEvNWuD7NbU92i8aKo9AhC9o2HOSsV8fiPDWH6s=;
	h=Subject:To:In-Reply-To:References:Date:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=am+7jrKpkUj1hrCFBSJKDI9CpdSXmQ5fzHdRntoyFkeScFewxujdCNwKSQjrhjfYl
	 BGX+0WC9LuF+gsmyjn9pGdW9s4FDxIaWC2DwG9esfX4ih70aspZZDKnhU2ot76lRyY
	 LOdrwuh93JUJwOTdODGx+07ZtPyFGX6Ec1U0zt8ad1q35dPu+U8KBI/+M7QxOCHgmE
	 3ACDWZpZnUNTe0CajauzpvcF+l44ygxVMgCVKAZ52xVxrduEr97IXgwei0BUxp5R4U
	 ORhao55GkMVzvltGs6NPAzVIm3F9J6BjaLjnWJAExgY8b7EKvuz6Js5/6JbMALF2tv
	 Nq/UrDwjQsusQ==
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 20E2550395
	for <op-tee@lists.trustedfirmware.org>; Fri, 18 Dec 2026 10:53:21 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NIWIihC6;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9902E45239;
	Fri, 18 Dec 2026 10:53:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C1661F000DA;
	Fri, 18 Dec 2026 10:53:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591200;
	bh=+hnt4uoFsnjemnK3y3meFxjHpofS1ggg/LCc3gZnRyo=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=NIWIihC6plV693RzYlo4H15+SFCdnysNurHcNo3EO40bW218nb9IsigZVR3Gl1tMs
	 fXsREaVU83zyaLsDQfm10PXyk6RBaGEXwHidErlq1/PvKhgG90uK1jZDOQqdLqvjZK
	 2FGR4SZ/8i1cjVZPIKQrqgphRx+hE9MyeC7zNZDOYoHR+SU4T3t++nWsmvVGvINwGi
	 kFhCDP+TU1iOjFjg9W5omAPquQRo+cl3+3unY06syrTh0PffJBVCdOSmcnGTVkkCyl
	 NmFgxcC4I0Q32j4X841edzUtaWEwSroVBAK4ZOBz+RuZKHV9Gnm9/KKGI4Gyh9JICR
	 OlW2a1gH81XLA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/2] optee: avoid phys_addr_t truncation in dynamic
 protected memory pool
To: Jingyi Sun <1045704958@qq.com>
In-Reply-To: <tencent_503B7C2FDA544BCD29B3FBB7AE5E059C9006@qq.com>
References: <20261206113813.9768-1-1045704958@qq.com>
 <tencent_503B7C2FDA544BCD29B3FBB7AE5E059C9006@qq.com>
Date: Fri, 18 Dec 2026 16:23:06 +0530
Message-Id: <179759118652.13118.3549383462564913693.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2950; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=EQYVwEvNWuD7NbU92i8aKo9AhC9o2HOSsV8fiPDWH6s=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVBWZPeG371Sp765QtzgskLlrbTy062m86x7Jw445Cw
 cYc0fqtHaUsDGJcDLJiiiypX79N2yb0rzbU6gQPzBxWJpAhDFycAjCRE1oMf7hDctnXHpqmFvZa
 V7PpuE/1zt6KtYH3tfbvvanJdXhyWjMjww67Rq/6/+EsLTvfpPVlPb8n9OPTtJVrDFKf5BYue5P
 bwwoA
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-6.50 / 15.00];
	BAYES_HAM(-3.00)[100.00%];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	MID_RHS_NOT_FQDN(0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	R_SPF_ALLOW(-0.20)[+ip4:172.234.252.31:c];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ASN(0.00)[asn:63949, ipnet:172.234.224.0/19, country:SG];
	RCVD_IN_DNSWL_NONE(0.00)[172.234.252.31:from];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_TO(0.00)[qq.com];
	DWL_DNSWL_BLOCKED(0.00)[kernel.org:dkim];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[6];
	RCVD_COUNT_TWO(0.00)[2];
	DNSWL_BLOCKED(0.00)[100.103.45.18:received];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	DKIM_TRACE(0.00)[kernel.org:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 20E2550395
X-Spamd-Bar: ------
Message-ID-Hash: XMN7LY2IDD4KA3VIWJTUPRLIWDJTQSQD
X-Message-ID-Hash: XMN7LY2IDD4KA3VIWJTUPRLIWDJTQSQD
X-MailFrom: sumit.garg@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/XMN7LY2IDD4KA3VIWJTUPRLIWDJTQSQD/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Sumit Garg via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Sumit Garg <sumit.garg@kernel.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> init_dyn_protmem() allocates DMA pages via tee_shm_alloc_dma_mem(), which
> sets rp->protmem->paddr from page_to_phys(page) (a 64-bit phys_addr_t on
> 32-bit kernels with LPAE, where optee_set_dma_mask() explicitly enables
> pa_width > 32). It then passes rp->protmem->paddr directly to
> gen_pool_add(), and protmem_pool_op_dyn_alloc() /
> protmem_pool_op_dyn_free() pass physical addresses directly through
> gen_pool_alloc() and gen_pool_free().
> 
> Because gen_pool stores addresses as unsigned long and treats 0 as an
> allocation failure, a dynamic protected memory pool above 4 GiB on a
> 32-bit LPAE kernel has its upper 32 bits truncated: allocations either
> fail with -ENOMEM when the low 32 bits are zero, or return a bogus low
> physical address that corrupts phys_to_page(pa) and underflows
> *offs = pa - rp->protmem->paddr.
> 
> Use gen_pool_add_virt() with PAGE_SIZE as a non-zero synthetic virtual
> base, obtain the full phys_addr_t via gen_pool_virt_to_phys(), and map
> sg_phys(sg) back to the synthetic address on free. Also pass the aligned
> size sz on the allocation error path to match gen_pool_alloc().
> 
> Fixes: 2b78d79cdf96 ("optee: FF-A: dynamic protected memory allocation")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jingyi Sun <1045704958@qq.com>
>
> diff --git a/drivers/tee/optee/protmem.c b/drivers/tee/optee/protmem.c
> index bf2c678108df..716e2b257ec0 100644
> --- a/drivers/tee/optee/protmem.c
> +++ b/drivers/tee/optee/protmem.c
> @@ -57,14 +57,19 @@ static int init_dyn_protmem(struct optee_protmem_dyn_pool *rp)
>  		goto err_put_shm;
>  	rp->protmem->flags |= TEE_SHM_DYNAMIC;
>  
> +	if (!rp->protmem->size || rp->protmem->size > ULONG_MAX - PAGE_SIZE) {
> +		rc = -EINVAL;
> +		goto err_reclaim;
> +	}
> +
>  	rp->gen_pool = gen_pool_create(PAGE_SHIFT, -1);
>  	if (!rp->gen_pool) {
>  		rc = -ENOMEM;
>  		goto err_reclaim;
>  	}
>  
> -	rc = gen_pool_add(rp->gen_pool, rp->protmem->paddr,
> -			  rp->protmem->size, -1);
> +	rc = gen_pool_add_virt(rp->gen_pool, PAGE_SIZE, rp->protmem->paddr,
> +			       rp->protmem->size, -1);
>  	if (rc)
>  		goto err_free_pool;
>  
> @@ -135,6 +140,7 @@ static int protmem_pool_op_dyn_alloc(struct tee_protmem_pool *pool,
>  {
>  	struct optee_protmem_dyn_pool *rp = to_protmem_dyn_pool(pool);
>  	size_t sz = ALIGN(size, PAGE_SIZE);
> +	unsigned long va;

FF-A is ARM64 only (ARM_FFA_TRANSPORT depends on ARM64) where unsigned long is 64
bits wide, so the commit below can't hit this. The dynamic pool became reachable on
32-bit with the SMC ABI support, so the Fixes tag should rather be:

Fixes: dbc2868b7b57 ("optee: smc abi: dynamic protected memory allocation")

Also, tee_shm_alloc_dma_mem() uses dma_alloc_pages() which only returns lowmem pages.
Please share exactly what is the platform configuration where this problem is seen.

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
