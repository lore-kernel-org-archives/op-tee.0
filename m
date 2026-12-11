Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F72606A33F
	for <op-tee@archiver.kernel.org>; Fri, 11 Dec 2026 10:46:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=dAFaDwbs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bj0uAwbH
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id B0CC85035B
	for <op-tee@archiver.kernel.org>; Fri, 11 Dec 2026 10:46:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1796985963;
	bh=Ra04CyU72y92aQfxCDJ3ln1XydiMwNH+W3WqJ/tt+FA=;
	h=To:Subject:Date:In-Reply-To:References:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=dAFaDwbsOkLI11Gj01tysQEMbm20u48Py54lgEeqyAIsW2pXsaAoYeoJ/qciSXLUd
	 uvIofpyYlCkKwDdio2nu8X4gWhmR8CFYcUkZvCDDidniLaAZR5IgFxfq3yaQGq4cRh
	 u4QY4OqvX0YJSJF9etjJzfLzJJrXOSzcSQls6uM9mogysjA3RT52fY/8sbhhhSBd4/
	 spmxk71/isdWYnJFscUGBNggjsIBkp/Pg7Q7VUZu+XCv45IjaBnhIvDDbemUVHseuh
	 C68GbkM9DLRKBf275hwoWHSAiuKM28wpw50SDwSEAI568WssScFwKCyUfFHQOR3AM4
	 48uslF5VKRtQA==
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 86EF65037A
	for <op-tee@lists.trustedfirmware.org>; Fri, 11 Dec 2026 10:43:25 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bj0uAwbH;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0C244408C4
	for <op-tee@lists.trustedfirmware.org>; Fri, 11 Dec 2026 10:43:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A68841F0092B;
	Fri, 11 Dec 2026 10:43:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985804;
	bh=SSx2gkOfHMaUklHg7Zf9MgwSCiae5LoAeqWIXmO/U94=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bj0uAwbHRGNdvJLYOSHilJXki4OqZaxZs+6RHMyb68kilbb/8epmBQCc3Qv/lffEm
	 4PWmq7yVkq2KC79z2/F3KCDIov42GYn7C6Ya3Ll0X5qN9ECU63/zU1HL2ptuaQ2iAm
	 TvtQPXmHcDC/tzBLIUylMcHgR6NPQL4G68nIc22xPkNlMPtF4+s76kgNnrDjooxEpS
	 qkkc5S6qVOGSUi74r1NsW7LyFRHXN5Avxvtvn44GW1BdScjidLOM266YLEjpXdsZ5A
	 tOceQKuVu5EIuVhkTs7RkH2UQg3POe0/emn9xIsZ1fOX608GP77lZ2gVAkLKSV3qR/
	 MTN9xmiBrFHPw==
To: lee@kernel.org,
	Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Kees Cook <kees+treewide@kernel.org>,
	op-tee@lists.trustedfirmware.org
Subject: [PATCH 08/10] tee: Reject zero or overflowing page_count in tee_shm_alloc_dma_mem()
Date: Fri, 11 Dec 2026 10:40:37 +0000
Message-ID: <20261211104200.3403178-9-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211104200.3403178-1-lee@kernel.org>
References: <20261211104200.3403178-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-5.60 / 15.00];
	BAYES_HAM(-3.00)[100.00%];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	MID_CONTAINS_FROM(1.00)[];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	R_MISSING_CHARSET(0.50)[];
	R_SPF_ALLOW(-0.20)[+ip4:172.234.252.31:c];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	RCVD_IN_DNSWL_LOW(-0.10)[172.234.252.31:from];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[kernel.org:+];
	ASN(0.00)[asn:63949, ipnet:172.234.224.0/19, country:SG];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[treewide];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	DNSWL_BLOCKED(0.00)[100.103.45.18:received];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	NEURAL_HAM(-0.00)[-1.000];
	ALIAS_RESOLVED(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[7];
	DWL_DNSWL_BLOCKED(0.00)[kernel.org:dkim];
	FROM_HAS_DN(0.00)[]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 86EF65037A
X-Spamd-Bar: -----
Message-ID-Hash: DC2J5DSSMMG2ZTODF4NBFQYFX7GTJCMR
X-Message-ID-Hash: DC2J5DSSMMG2ZTODF4NBFQYFX7GTJCMR
X-MailFrom: lee@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/DC2J5DSSMMG2ZTODF4NBFQYFX7GTJCMR/>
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

tee_shm_alloc_dma_mem() computes page_count * PAGE_SIZE without
checking for zero or integer overflow, and
optee_protmem_alloc_dyn_pool() divides min_size by PAGE_SIZE without
rejecting values smaller than PAGE_SIZE.  Passing page_count == 0 or an
overflowing count into dma_alloc_pages() leads to zero-sized or
truncated DMA allocations.

Validate page_count with a zero check and check_mul_overflow() in
tee_shm_alloc_dma_mem(), and reject min_size < PAGE_SIZE in
optee_protmem_alloc_dyn_pool().

Fixes: ab09dd6d9201 ("tee: add tee_shm_alloc_dma_mem()")
Closes: https://sashiko.dev/#/bug/linux-e7005ef2-6d1a-4259-92b8-60d62935fc52
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/tee/optee/protmem.c |  5 +++++
 drivers/tee/tee_shm.c       | 13 ++++++++-----
 2 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/tee/optee/protmem.c b/drivers/tee/optee/protmem.c
index cf9e693b0ebf..2947249b91dd 100644
--- a/drivers/tee/optee/protmem.c
+++ b/drivers/tee/optee/protmem.c
@@ -313,6 +313,11 @@ struct tee_protmem_pool *optee_protmem_alloc_dyn_pool(struct optee *optee,
 			goto err_kfree_eps;
 	}
 
+	if (min_size < PAGE_SIZE) {
+		rc = -EINVAL;
+		goto err_kfree_eps;
+	}
+
 	rc = optee_set_dma_mask(optee, pa_width);
 	if (rc)
 		goto err_kfree_eps;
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
2.56.1.987.g2ec0ab4260-goog

