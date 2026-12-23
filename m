Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66759606A31A
	for <op-tee@archiver.kernel.org>; Wed, 23 Dec 2026 11:26:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=06ymF28m;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWd86v0P
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id B9F075035F
	for <op-tee@archiver.kernel.org>; Wed, 23 Dec 2026 11:26:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1798025180;
	bh=bkEL9EwmBYF7nn1UtoYKPK8Sc5e440Tl0/pQJKqQimM=;
	h=To:Subject:Date:In-Reply-To:References:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=06ymF28myujqUaHVZyROSA9+TcJOb2WdflAqHpluqaNfNQ1yIVtqyck+r5h2vQ99I
	 GTXOBwfp2fLwvzs7Rt433V6ib2YIOV1l0Y5Gvf11bntLeirmlZ2Pr5dW9/Lro/0s9k
	 VOj4N+7ZqWrHK3vXaXQUBZdPASDFxSJED1yc3svrDNtdN2jBTxrAc3pThb3HHiyFec
	 n4j1EdFHo5nH3sn2ERJjU8X7XSceIw2hWoI3V1yUNLHLln/ej6OIDYFT6s8uQ8mPF6
	 zq1XPN+EtiZggWsRHTqShWQY+VW2RzFl92F7x+7ULXYLBxl562UQ9ODt91AB8umkiM
	 WMEDI3DPJy53w==
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 9C1FD50373
	for <op-tee@lists.trustedfirmware.org>; Wed, 23 Dec 2026 11:23:43 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWd86v0P;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F07C56132D
	for <op-tee@lists.trustedfirmware.org>; Wed, 23 Dec 2026 11:23:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B82B1F000D9;
	Wed, 23 Dec 2026 11:23:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798025022;
	bh=GlKmQ420h9yb72l43XJpxj9lijhMNnbzUAopJyKBeKU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BWd86v0PX27/aaBveEsbwFgrN+vhvnXDlqZaBNqLTw7Xoei6mzFVsOcgPP6UvLgkQ
	 m7L2fHmKchiwX07K2TZF6uhrJC5GoAjJzGSOiCR95VyNpjSzz11cjLEPWKB71+T6q1
	 ZhH5Ua/c5LhURNk8UYi+gTS/NEMtBErp2hiyWf2JWrCw/6rJWHhOhZ3sqhVFE9XXk1
	 +GSVFZh+iZzhWQSpoXI/IAEAoi+kYbHs/W55lzdiFAz8mYZK0IKwGwxd90qb4R7oSs
	 wMXDMCAYMkbt1z03MJH2KFMrJGBREaMLALpAqFj/Fpvi2V1w6aN4yc7CJWPa4KuwNQ
	 0Es9MVSnbdu0w==
To: lee@kernel.org,
	Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Kees Cook <kees+treewide@kernel.org>,
	op-tee@lists.trustedfirmware.org
Subject: [PATCH v2 08/10] tee: Reject zero or overflowing page_count in tee_shm_alloc_dma_mem()
Date: Wed, 23 Dec 2026 11:20:35 +0000
Message-ID: <20261223112206.439748-9-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223112206.439748-1-lee@kernel.org>
References: <20261223112206.439748-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-6.50 / 15.00];
	BAYES_HAM(-3.00)[100.00%];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	MID_CONTAINS_FROM(1.00)[];
	DWL_DNSWL_LOW(-1.00)[kernel.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	R_MISSING_CHARSET(0.50)[];
	R_SPF_ALLOW(-0.20)[+ip4:172.105.4.254:c];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[kernel.org:+];
	ASN(0.00)[asn:63949, ipnet:172.105.0.0/19, country:SG];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[treewide];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	DNSWL_BLOCKED(0.00)[172.105.4.254:from,100.103.45.18:received];
	ALIAS_RESOLVED(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	RCPT_COUNT_SEVEN(0.00)[7];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_HAS_DN(0.00)[]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 9C1FD50373
X-Spamd-Bar: ------
Message-ID-Hash: AIQI2Q2PIOHA3JOCOMPUMZXIRKGOAUXS
X-Message-ID-Hash: AIQI2Q2PIOHA3JOCOMPUMZXIRKGOAUXS
X-MailFrom: lee@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/AIQI2Q2PIOHA3JOCOMPUMZXIRKGOAUXS/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Lee Jones via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Lee Jones <lee@kernel.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

tee_shm_alloc_dma_mem() allocates a buffer of page_count * PAGE_SIZE
bytes without checking for zero or multiplication overflow.  If
page_count is zero (for example when optee_protmem_alloc_dyn_pool()
receives a firmware min_size smaller than PAGE_SIZE), dma_alloc_pages()
is called with size 0, which can free the page and return a dangling
pointer on the direct-DMA path (or NULL on CMA/IOMMU paths).  If
page_count * PAGE_SIZE wraps, a tiny DMA allocation backs a much larger
page_count, causing out-of-bounds memory access and DMA corruption.
Additionally, get_protmem_config() previously narrowed the 64-bit
firmware min_size into size_t before validation, allowing upper 32-bit
truncation on 32-bit kernels.

Reject page_count == 0 or multiplication overflow via
check_mul_overflow() in tee_shm_alloc_dma_mem() before calling
dma_alloc_pages().  Keep min_size as u64 in get_protmem_config() and
optee_protmem_alloc_dyn_pool(), reject zero or overflowing values
against SIZE_MAX - (PAGE_SIZE - 1), and round min_size up to whole
pages with DIV_ROUND_UP() so non-zero sub-page requests (such as 4 KiB
on 16 KiB or 64 KiB page kernels) still succeed safely.

Fixes: ab09dd6d9201 ("tee: add tee_shm_alloc_dma_mem()")
Fixes: 2b78d79cdf96 ("optee: FF-A: dynamic protected memory allocation")
Closes: https://sashiko.dev/#/bug/linux-e7005ef2-6d1a-4259-92b8-60d62935fc52
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Keep min_size as u64 in get_protmem_config() and
   optee_protmem_alloc_dyn_pool() to avoid 32-bit truncation, reject
   zero or overflowing values against SIZE_MAX - (PAGE_SIZE - 1), and
   round up with DIV_ROUND_UP() so sub-page sizes work on 16K/64K page
   kernels
 - Drop Sumit Garg's v1 Reviewed-by following rework
 - Rebase onto latest linux-next

 drivers/tee/optee/protmem.c | 11 ++++++++---
 drivers/tee/tee_shm.c       | 13 ++++++++-----
 2 files changed, 16 insertions(+), 8 deletions(-)

diff --git a/drivers/tee/optee/protmem.c b/drivers/tee/optee/protmem.c
index cf9e693b0ebf..e1962eae77d5 100644
--- a/drivers/tee/optee/protmem.c
+++ b/drivers/tee/optee/protmem.c
@@ -203,7 +203,7 @@ static struct tee_protmem_pool_ops protmem_pool_ops_dyn = {
 };
 
 static int get_protmem_config(struct optee *optee, u32 use_case,
-			      size_t *min_size, u_int *pa_width,
+			      u64 *min_size, u_int *pa_width,
 			      u32 *mem_attrs, u_int *ma_count)
 {
 	struct tee_param params[2] = {
@@ -288,7 +288,7 @@ struct tee_protmem_pool *optee_protmem_alloc_dyn_pool(struct optee *optee,
 						      enum tee_dma_heap_id id)
 {
 	struct optee_protmem_dyn_pool *rp;
-	size_t min_size;
+	u64 min_size;
 	u_int pa_width;
 	int rc;
 
@@ -313,13 +313,18 @@ struct tee_protmem_pool *optee_protmem_alloc_dyn_pool(struct optee *optee,
 			goto err_kfree_eps;
 	}
 
+	if (!min_size || min_size > SIZE_MAX - (PAGE_SIZE - 1)) {
+		rc = -EINVAL;
+		goto err_kfree_eps;
+	}
+
 	rc = optee_set_dma_mask(optee, pa_width);
 	if (rc)
 		goto err_kfree_eps;
 
 	rp->pool.ops = &protmem_pool_ops_dyn;
 	rp->optee = optee;
-	rp->page_count = min_size / PAGE_SIZE;
+	rp->page_count = DIV_ROUND_UP((size_t)min_size, PAGE_SIZE);
 	mutex_init(&rp->mutex);
 
 	return &rp->pool;
diff --git a/drivers/tee/tee_shm.c b/drivers/tee/tee_shm.c
index 5adc23a6c86b..4bc1dc0ebf65 100644
--- a/drivers/tee/tee_shm.c
+++ b/drivers/tee/tee_shm.c
@@ -288,17 +288,21 @@ struct tee_shm *tee_shm_alloc_dma_mem(struct tee_context *ctx,
 	struct tee_shm_dma_mem *dma_mem;
 	dma_addr_t dma_addr;
 	struct page *page;
+	size_t size;
+
+	if (!page_count || check_mul_overflow(page_count, PAGE_SIZE, &size))
+		return ERR_PTR(-EINVAL);
 
 	if (!tee_device_get(teedev))
 		return ERR_PTR(-EINVAL);
 
-	page = dma_alloc_pages(&teedev->dev, page_count * PAGE_SIZE,
+	page = dma_alloc_pages(&teedev->dev, size,
 			       &dma_addr, DMA_BIDIRECTIONAL, GFP_KERNEL);
 	if (!page)
 		goto err_put_teedev;
 
 	dma_sync_single_for_device(&teedev->dev, dma_addr,
-				   page_count * PAGE_SIZE, DMA_BIDIRECTIONAL);
+				   size, DMA_BIDIRECTIONAL);
 
 	dma_mem = kzalloc_obj(*dma_mem);
 	if (!dma_mem)
@@ -309,7 +313,7 @@ struct tee_shm *tee_shm_alloc_dma_mem(struct tee_context *ctx,
 	dma_mem->shm.paddr = page_to_phys(page);
 	dma_mem->dma_addr = dma_addr;
 	dma_mem->page = page;
-	dma_mem->shm.size = page_count * PAGE_SIZE;
+	dma_mem->shm.size = size;
 	dma_mem->shm.flags = TEE_SHM_DMA_MEM;
 
 	teedev_ctx_get(ctx);
@@ -317,8 +321,7 @@ struct tee_shm *tee_shm_alloc_dma_mem(struct tee_context *ctx,
 	return &dma_mem->shm;
 
 err_free_pages:
-	dma_free_pages(&teedev->dev, page_count * PAGE_SIZE, page, dma_addr,
-		       DMA_BIDIRECTIONAL);
+	dma_free_pages(&teedev->dev, size, page, dma_addr, DMA_BIDIRECTIONAL);
 err_put_teedev:
 	tee_device_put(teedev);
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

