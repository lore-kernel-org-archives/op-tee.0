Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B655606A31A
	for <op-tee@archiver.kernel.org>; Thu, 10 Dec 2026 17:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=2hhgIP5l;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kLqv1zK0
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id E4DBA5035B
	for <op-tee@archiver.kernel.org>; Thu, 10 Dec 2026 17:56:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1796925413;
	bh=60bVgxJRg07N70ptqR3H9iGSpoeMJOurzaUXPzR1VPU=;
	h=Date:In-Reply-To:References:Subject:To:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=2hhgIP5lzPpXTLrUf2lCudViwMNzT9HZIqskDnzJxOXkMVjTtW1cWfJHa82yp75PI
	 YuhxQaNyG/9nixC5QYlFA/l1+Ayz+3uejBMopwC++0+Vgjx8XWn78pgAFDO2SBYEiE
	 b4gHNw8YXAevjEbYhUj45q/ekYJzpn5FKJNgPOCMTRowqn5qWLdB0zLH6AYkAcgnQP
	 s7W4P03iw5DIOs4a81X9Y35Dtx6pdvYln3kEdQ6da1jcGAANU400jSvKqoi804M02A
	 pMrDlED0EZ8DKHAPezvLpuO/Y72HqHRGlv87xF5IRdFKteDuMi0d1QUQOeex3pWz/N
	 wGvgqtLFmQMpA==
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 4139D5035F
	for <op-tee@lists.trustedfirmware.org>; Thu, 10 Dec 2026 17:52:33 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kLqv1zK0;
	dkim-atps=neutral
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bc23a9d3ddso734285e9.1
        for <op-tee@lists.trustedfirmware.org>; Thu, 10 Dec 2026 09:52:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925152; x=1797529952; darn=lists.trustedfirmware.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xjYepXU+v40CFKAepEdHt90wF9M/ghCtPUlWN1EpcEQ=;
        b=kLqv1zK0Z+1Iv7d515ei1O4Coj9riOiwFqN2/uJ8sY5SF4rRz+80+U1eIajLoW6lIy
         gG0jvtOCAlFDzv66UQR5STR+Bpz74DpYbux289SMM/Mq7hsS7ugTvq+ZYS3cAPo1Veze
         A+xRnH+dGz1zq8uFV4FumkmJjKyqfpaOyKjeCc6ZHQe6PmqNhiT9zUHNI7jorjIz/Pmv
         MViwlCVmMsZC1+uP2wm8GBMRt5AZsjsernE/dRYpSKGGDwbFvyI8AIH8Y9BCyYK7kj/U
         bn8tcoQVHzcZu4GjCHwBMg8g8CAXjhDRWcRArUxo8G6nz7ZFHsyrfAEl9q95WmtzPh8q
         mv2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925152; x=1797529952;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xjYepXU+v40CFKAepEdHt90wF9M/ghCtPUlWN1EpcEQ=;
        b=wGETUaXd+7mbdlg9FYHkTOVcjwyw7OrL03QGT6/VCq8iLZ5l+MMR3Pm9JZYFphgdhp
         2aiNBtq2gTgFKd/QdNY89pmQITqJISWfQe01NKU/Hvf/S5MSlKtkt8Xc4C12cqFYcfvM
         FaSPQSArv0dsO7Vz50WcwTUXAWHNNgiotg1aLC2GMJXZX+CcMKyZzz8a/f+IngWndr1P
         CGDJAd0TowHWmd2BhyV0R2rOqAmJ6XdkWtijMQnjGFA5hXi78E6kfHSX8UaO13rYQtsF
         urB8CO40PH9gmfYXjimF6dxyFVFnwUE7x9HicjHtAbCljCbQG9KRAaeKUBNclS3Aa/jX
         HpQg==
X-Forwarded-Encrypted: i=1; AL+hErEyjCmC+OYK+lreSutYiY2Ia+M+8PP+iegVP9VTvqDI+ZqRWg4SRImveY88Rnf2MBhV917OvU4=@lists.trustedfirmware.org
X-Gm-Message-State: APuU4Z+cFNf7HZnKYEOaEh28U57zwbqH6VmL6kWFWcyAni+WDUzhD3BE
	KSI2KzGvCl9efTbqQMDX/qVEphs8JUvfY1HZ6oh3bD2d7IruzF3+vhSTPOQazw9VxQJH9HcAE0/
	pSWonHJcMwEzcyqdVUxZM0Q==
X-Received: from wrop11.prod.google.com ([2002:adf:f20b:0:b0:4b7:c81b:b8e8])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:474e:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bc27a1ffb6mr1907255e9.19.1796925152026;
 Thu, 10 Dec 2026 09:52:32 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:09 +0000
In-Reply-To: <20261210175209.224169-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-10-vdonnefort@google.com>
Subject: [PATCH v4 9/9] optee: Unmap dynamic protected memory from direct map
To: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org,
	akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-0.70 / 15.00];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	MID_CONTAINS_FROM(1.00)[];
	MV_CASE(0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[google.com,reject];
	FORGED_SENDER(0.30)[vdonnefort@google.com,34oyaawokbnksalkkbcloqdlldib.zljlm-qbbifpqp.qorpqbacfojtxob.lod@flex--vdonnefort.bounces.google.com];
	R_DKIM_ALLOW(-0.20)[google.com:s=20260707];
	R_SPF_ALLOW(-0.20)[+ip4:209.85.128.0/17:c];
	MIME_GOOD(-0.10)[text/plain];
	FROM_HAS_DN(0.00)[];
	ARC_NA(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[25];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[google.com:+];
	RCVD_COUNT_ONE(0.00)[1];
	ASN(0.00)[asn:15169, ipnet:209.85.128.0/17, country:US];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[vdonnefort@google.com,34oyaawokbnksalkkbcloqdlldib.zljlm-qbbifpqp.qorpqbacfojtxob.lod@flex--vdonnefort.bounces.google.com];
	TO_DN_SOME(0.00)[];
	ALIAS_RESOLVED(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	DWL_DNSWL_BLOCKED(0.00)[google.com:dkim];
	RWL_MAILSPIKE_POSSIBLE(0.00)[209.85.128.69:from];
	TAGGED_RCPT(0.00)[dt];
	RCVD_IN_DNSWL_NONE(0.00)[209.85.128.69:from]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 4139D5035F
X-Spamd-Bar: /
Message-ID-Hash: 55C6PMJ2IJNRAZJSTXWEYZQQURKCIVDE
X-Message-ID-Hash: 55C6PMJ2IJNRAZJSTXWEYZQQURKCIVDE
X-MailFrom: 34OYaawoKBnksalkkbcloqdlldib.Zljlm-qbbifpqp.qorpqbacfojtXob.lod@flex--vdonnefort.bounces.google.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/55C6PMJ2IJNRAZJSTXWEYZQQURKCIVDE/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Vincent Donnefort via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Vincent Donnefort <vdonnefort@google.com>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When memory is lent to secure world, fatal CPU speculative reads can
still occur while it retains a cacheable mapping. Use zap_direct_map()
and restore_direct_map() to unmap pages before lending and restore them
upon reclaim.

If the architecture cannot modify the direct map globally, a
lendable-dma-pool reserved-memory node can be used to back those
allocations.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 drivers/tee/optee/protmem.c | 55 +++++++++++++++++++++++++++++--------
 1 file changed, 44 insertions(+), 11 deletions(-)

diff --git a/drivers/tee/optee/protmem.c b/drivers/tee/optee/protmem.c
index bf2c678108df..b6f698e25421 100644
--- a/drivers/tee/optee/protmem.c
+++ b/drivers/tee/optee/protmem.c
@@ -6,6 +6,7 @@
 
 #include <linux/errno.h>
 #include <linux/genalloc.h>
+#include <linux/set_memory.h>
 #include <linux/slab.h>
 #include <linux/string.h>
 #include <linux/tee_core.h>
@@ -21,6 +22,7 @@ struct optee_protmem_dyn_pool {
 	u_int mem_attr_count;
 	refcount_t refcount;
 	u32 use_case;
+	bool unmapped;
 	struct tee_shm *protmem;
 	/* Protects when initializing and tearing down this struct */
 	struct mutex mutex;
@@ -32,6 +34,33 @@ to_protmem_dyn_pool(struct tee_protmem_pool *pool)
 	return container_of(pool, struct optee_protmem_dyn_pool, pool);
 }
 
+static int zap_direct_map_dyn_protmem(struct optee_protmem_dyn_pool *rp)
+{
+	int ret;
+
+	ret = zap_direct_map(phys_to_page(rp->protmem->paddr),
+			     rp->protmem->size >> PAGE_SHIFT);
+	if (ret && ret != -ENODEV)
+		return ret;
+
+	rp->unmapped = !ret;
+
+	return 0;
+}
+
+static void restore_direct_map_dyn_protmem(struct optee_protmem_dyn_pool *rp)
+{
+	if (WARN_ON(!rp->protmem))
+		return;
+
+	if (!rp->unmapped)
+		return;
+
+	restore_direct_map(phys_to_page(rp->protmem->paddr),
+			   rp->protmem->size >> PAGE_SHIFT);
+	rp->unmapped = false;
+}
+
 static int init_dyn_protmem(struct optee_protmem_dyn_pool *rp)
 {
 	int rc;
@@ -42,19 +71,15 @@ static int init_dyn_protmem(struct optee_protmem_dyn_pool *rp)
 		goto err_null_protmem;
 	}
 
-	/*
-	 * TODO unmap the memory range since the physical memory will
-	 * become inaccesible after the lend_protmem() call.
-	 *
-	 * If the platform supports a hypervisor at EL2, it will unmap the
-	 * intermediate physical memory for us and stop cache pre-fetch of
-	 * the memory.
-	 */
+	rc = zap_direct_map_dyn_protmem(rp);
+	if (rc)
+		goto err_put_shm;
+
 	rc = rp->optee->ops->lend_protmem(rp->optee, rp->protmem,
 					  rp->mem_attrs,
 					  rp->mem_attr_count, rp->use_case);
 	if (rc)
-		goto err_put_shm;
+		goto err_restore_direct_map;
 	rp->protmem->flags |= TEE_SHM_DYNAMIC;
 
 	rp->gen_pool = gen_pool_create(PAGE_SHIFT, -1);
@@ -75,7 +100,12 @@ static int init_dyn_protmem(struct optee_protmem_dyn_pool *rp)
 	gen_pool_destroy(rp->gen_pool);
 	rp->gen_pool = NULL;
 err_reclaim:
-	rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem);
+	if (rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem)) {
+		rp->unmapped = false;
+		goto err_put_shm;
+	}
+err_restore_direct_map:
+	restore_direct_map_dyn_protmem(rp);
 err_put_shm:
 	tee_shm_put(rp->protmem);
 err_null_protmem:
@@ -111,7 +141,10 @@ static void release_dyn_protmem(struct optee_protmem_dyn_pool *rp)
 	gen_pool_destroy(rp->gen_pool);
 	rp->gen_pool = NULL;
 
-	rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem);
+	if (!rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem))
+		restore_direct_map_dyn_protmem(rp);
+	else
+		rp->unmapped = false;
 	rp->protmem->flags &= ~TEE_SHM_DYNAMIC;
 
 	WARN(refcount_read(&rp->protmem->refcount) != 1, "Unexpected refcount");
-- 
2.56.1.987.g2ec0ab4260-goog

