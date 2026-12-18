Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B544606A681
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 11:04:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=B4aBbgJM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ngu2e6A7
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 994C25039D
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 11:04:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1797591887;
	bh=Wd3rbetoButmABBbczElUUevotUIIHiqUTx2ZkFuX2Q=;
	h=Subject:To:In-Reply-To:References:Date:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=B4aBbgJMoH6JZeJJNNUNW/MsD1Xb7JBReQRHVq7PWbDFU8zbJ+36FkxNU/jJxeG2G
	 yTbsVLd+a9fHZpns7QF2VuUiSttAPBBmO3/MfGXY3pNgSaM/3JhJwU5/cTDP50CRrf
	 PTro1PT3Zv9BFhDBl+h2jDOs95zm+0QcgcATTPfPaipWArVbjapHCiiETSOSMsAg7V
	 6gQTh5L6K/ztt6y1kCjxpaoBat4JRBG+AbwvrIQoTsqsfRJainjsJZgcjFdj4OzbQ5
	 Fz/sK82pjhdrmw5F0kq2awdeiAL//5t/E5C/mXTnWS5ZChlzlgbNSVN7JLeVRPS/cI
	 J01U0x7jk2PVQ==
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 314D05039D
	for <op-tee@lists.trustedfirmware.org>; Fri, 18 Dec 2026 11:04:21 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ngu2e6A7;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A9346458BA;
	Fri, 18 Dec 2026 11:04:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 652621F000DE;
	Fri, 18 Dec 2026 11:04:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591860;
	bh=/DQragIpps+Q1zyO2CVGZkhqDjE0zslRpKScakf13MA=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=ngu2e6A7gVcG36c7qOzkDvd8kVPAyQbB5xBgNRavpuIynXNCaaBZduXwywk7H3RHv
	 F2IFuKCWonjcwIdJw5OQtfpoVn6aIjOMKEH9PyOb2/L2DqcbMORBgSU1InvBSF1Dzz
	 vGiYvVYK7oRbMGaYCsYPfNQvxf1sc6tKHmx7aXermX8RQ601m03bw4Lj4Mr6uM+oyn
	 boQmhmjNCLiMsoRevuyOHyYZ+fBYOzjKFn3OAlHzWUXmdPUu3k3k/bsYqZ2GkvYLbK
	 uPdh3ctAsxRQtp2hukG3h09HYC4vcKWEOxPBRRxKVuNglZgcJe2+LD2xYn5utlGUy3
	 cBOcGyprdl/sw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 9/9] optee: Unmap dynamic protected memory from
 direct map
To: Vincent Donnefort <vdonnefort@google.com>
In-Reply-To: <20261210175209.224169-10-vdonnefort@google.com>
References: <20261210175209.224169-1-vdonnefort@google.com>
 <20261210175209.224169-10-vdonnefort@google.com>
Date: Fri, 18 Dec 2026 16:33:54 +0530
Message-Id: <179759183488.13118.574574643652463018.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5131; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=Wd3rbetoButmABBbczElUUevotUIIHiqUTx2ZkFuX2Q=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVhVV+Vi12cziSkPxa3Uu4JnTCCekzr6rerv8wcUdHy
 cVnKt43O0pZGMS4GGTFFFlSv36btk3oX22o1QkemDmsTCBDGLg4BWAi/bMYGT7c7g2of36VYZYP
 k3LS5faMeYbFR7VkvXdePhy6s+u1VibD/7JuE7E1nQz3rwl8sZq82DHPOSF4ad0xzgM9xY8/l9y
 fxQ8A
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-6.00 / 15.00];
	BAYES_HAM(-3.00)[100.00%];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	SUSPICIOUS_RECIPS(1.50)[];
	DWL_DNSWL_LOW(-1.00)[kernel.org:dkim];
	MID_RHS_NOT_FQDN(0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	R_SPF_ALLOW(-0.20)[+ip4:172.234.252.31:c];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	MIME_GOOD(-0.10)[text/plain];
	ASN(0.00)[asn:63949, ipnet:172.234.224.0/19, country:SG];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_TWELVE(0.00)[25];
	TO_DN_SOME(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[172.234.252.31:from];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TAGGED_RCPT(0.00)[dt];
	NEURAL_HAM(-0.00)[-1.000];
	ALIAS_RESOLVED(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	DKIM_TRACE(0.00)[kernel.org:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 314D05039D
X-Spamd-Bar: ------
Message-ID-Hash: UGSKAYLOWRLGVSLFYCZX2YMDOD2JIJZ5
X-Message-ID-Hash: UGSKAYLOWRLGVSLFYCZX2YMDOD2JIJZ5
X-MailFrom: sumit.garg@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/UGSKAYLOWRLGVSLFYCZX2YMDOD2JIJZ5/>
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

> When memory is lent to secure world, fatal CPU speculative reads can
> still occur while it retains a cacheable mapping. Use zap_direct_map()
> and restore_direct_map() to unmap pages before lending and restore them
> upon reclaim.
> 
> If the architecture cannot modify the direct map globally, a
> lendable-dma-pool reserved-memory node can be used to back those
> allocations.
> 
> Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
>
> diff --git a/drivers/tee/optee/protmem.c b/drivers/tee/optee/protmem.c
> index bf2c678108df..b6f698e25421 100644
> --- a/drivers/tee/optee/protmem.c
> +++ b/drivers/tee/optee/protmem.c
> @@ -6,6 +6,7 @@
>  
>  #include <linux/errno.h>
>  #include <linux/genalloc.h>
> +#include <linux/set_memory.h>
>  #include <linux/slab.h>
>  #include <linux/string.h>
>  #include <linux/tee_core.h>
> @@ -21,6 +22,7 @@ struct optee_protmem_dyn_pool {
>  	u_int mem_attr_count;
>  	refcount_t refcount;
>  	u32 use_case;
> +	bool unmapped;
>  	struct tee_shm *protmem;
>  	/* Protects when initializing and tearing down this struct */
>  	struct mutex mutex;
> @@ -32,6 +34,33 @@ to_protmem_dyn_pool(struct tee_protmem_pool *pool)
>  	return container_of(pool, struct optee_protmem_dyn_pool, pool);
>  }
>  
> +static int zap_direct_map_dyn_protmem(struct optee_protmem_dyn_pool *rp)
> +{
> +	int ret;
> +
> +	ret = zap_direct_map(phys_to_page(rp->protmem->paddr),
> +			     rp->protmem->size >> PAGE_SHIFT);
> +	if (ret && ret != -ENODEV)
> +		return ret;
> +
> +	rp->unmapped = !ret;
> +
> +	return 0;
> +}
> +
> +static void restore_direct_map_dyn_protmem(struct optee_protmem_dyn_pool *rp)
> +{
> +	if (WARN_ON(!rp->protmem))
> +		return;
> +
> +	if (!rp->unmapped)
> +		return;
> +
> +	restore_direct_map(phys_to_page(rp->protmem->paddr),
> +			   rp->protmem->size >> PAGE_SHIFT);
> +	rp->unmapped = false;
> +}
> +
>  static int init_dyn_protmem(struct optee_protmem_dyn_pool *rp)
>  {
>  	int rc;
> @@ -42,19 +71,15 @@ static int init_dyn_protmem(struct optee_protmem_dyn_pool *rp)
>  		goto err_null_protmem;
>  	}
>  
> -	/*
> -	 * TODO unmap the memory range since the physical memory will
> -	 * become inaccesible after the lend_protmem() call.
> -	 *
> -	 * If the platform supports a hypervisor at EL2, it will unmap the
> -	 * intermediate physical memory for us and stop cache pre-fetch of
> -	 * the memory.
> -	 */
> +	rc = zap_direct_map_dyn_protmem(rp);
> +	if (rc)
> +		goto err_put_shm;
> +
>  	rc = rp->optee->ops->lend_protmem(rp->optee, rp->protmem,
>  					  rp->mem_attrs,
>  					  rp->mem_attr_count, rp->use_case);
>  	if (rc)
> -		goto err_put_shm;
> +		goto err_restore_direct_map;
>  	rp->protmem->flags |= TEE_SHM_DYNAMIC;
>  
>  	rp->gen_pool = gen_pool_create(PAGE_SHIFT, -1);
> @@ -75,7 +100,12 @@ static int init_dyn_protmem(struct optee_protmem_dyn_pool *rp)
>  	gen_pool_destroy(rp->gen_pool);
>  	rp->gen_pool = NULL;
>  err_reclaim:
> -	rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem);
> +	if (rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem)) {

+1 to Sashiko's comment here [1]. tee_shm_put() still returns these pages to CMA while they are
zapped from the direct map, and may still be owned by the secure world. The only safe option on
reclaim failure is to leak rp->protmem instead, something like:

  err_reclaim:
 -	if (rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem)) {
 -		rp->unmapped = false;
 -		goto err_put_shm;
 -	}
 +	if (rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem))
 +		/* <warn here for secure world leak> */
 +		goto err_null_protmem;

Maybe just add a warning for the user about leak to the secure world.

BTW, freeing memory that is still lent to the secure world on reclaim failure is a pre-existing
issue since commit 2b78d79cdf96 ("optee: FF-A: dynamic protected memory allocation"). So shouldn't
this leak handling be a separate fix eligible for backport, with this patch on top of it?

[1] https://lore.kernel.org/r/sashiko-outbox-264198@kernel.org

> +		rp->unmapped = false;
> +		goto err_put_shm;
> +	}
> +err_restore_direct_map:
> +	restore_direct_map_dyn_protmem(rp);
>  err_put_shm:
>  	tee_shm_put(rp->protmem);
>  err_null_protmem:
> @@ -111,7 +141,10 @@ static void release_dyn_protmem(struct optee_protmem_dyn_pool *rp)
>  	gen_pool_destroy(rp->gen_pool);
>  	rp->gen_pool = NULL;
>  
> -	rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem);
> +	if (!rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem))
> +		restore_direct_map_dyn_protmem(rp);
> +	else
> +		rp->unmapped = false;

Ditto, rather:

 -	if (!rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem))
 -		restore_direct_map_dyn_protmem(rp);
 -	else
 -		rp->unmapped = false;
 +	if (rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem)) {
 +		/* <warn here for secure world leak> */
 +		rp->protmem = NULL;
 +		return;
 +	}
 +	restore_direct_map_dyn_protmem(rp);

Rest of the OP-TEE changes look good to me.

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
