Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C6B0606A31D
	for <op-tee@archiver.kernel.org>; Mon,  7 Dec 2026 08:09:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=sdevByW1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=NDj4vTKM
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id C5F0F50379
	for <op-tee@archiver.kernel.org>; Mon,  7 Dec 2026 08:09:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1796630950;
	bh=ll8E2fV1bSp3xQOiGw0nEbCdxKHeNPIJv6ln20WZzVY=;
	h=To:Subject:Date:In-Reply-To:References:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=sdevByW1wEwVzs3NcKxWhMsb8sRAWs4HfZy8Dvp5iEnHeD92x3vJVE1dzw/QmuIDP
	 gpnbRByfD7A5enXC3CjsoqdofyQA6Y2xVMXd2p/Mv9Tecc7l4TOXGK6mvCuHzOFrxl
	 T56exBO5J2iGHgK8RWRCXDn8jYxeIQtc2MTypivclh84/anzkPut5hM50f3bgFivbr
	 uvYgvMHxqVevCRzWgig7n4RBVNNsMmFLnShLXP9BVDw3hOQwOuTGK9dW6HW769DmVU
	 H8RIGF0JBKN/ZwwU6wsFdcB/wWMziutxCHMI9lhUglOnHNDw2j7jbD1tLFJvmwfkdr
	 wd7bZMMaW9Wjg==
Received: from out203-205-221-192.mail.qq.com (out203-205-221-192.mail.qq.com [203.205.221.192])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id EF19C45528
	for <op-tee@lists.trustedfirmware.org>; Sun,  6 Dec 2026 11:38:28 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (1024-bit key; unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=NDj4vTKM;
	dkim-atps=neutral
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796557106; bh=mbS15zT8EGVhLwYgEZMMSTZGITtqsEe1AazM6qAl9Y0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NDj4vTKM2YQD7VN2TLPBWaQ7ChuijldmzjvLCy4+YSV3+P0OzVyBWVNvbX7Ci2g6e
	 hNFEdLPyvf/wZrpN3Gl+YdlLvosSCVnsAF3PisZm2cgHHzVnDZvqTix6y2xnJMW5l2
	 N4lPqHytUYvdqVNMG5We7hkjv3J+6wkrfjcNuwwQ=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 98F1AECE; Sun, 06 Dec 2026 19:38:15 +0800
X-QQ-mid: xmsmtpt1796557100t0dfu0zl6
Message-ID: <tencent_808420E165D0F45BE84E71DD3D75EF2BA209@qq.com>
X-QQ-XMAILINFO: MllZffuBkEb5i5FyuRn75HevwmQHEzKebeu/33WJ8tedZZHFZTC4JCBmK4/cqz
	 blk0rkwgXz6gqK79u69sKfQcAIHTDnvRT1+IHWxHFTENs0IxdFgImzbiL8vizGSQh7KKIXgwlTtL
	 bSWUQy3LSWWyXzORYfr56Fk6a7gktp1/DhbCB9V5gnOHBq0qMHqvAliqknWsgEGqq0WhaBYrP8gV
	 ixBLRWJtyGCunMc1ys46WKFgfCa8zOZBi6FOtov/+N+44ZLCMBqeA6yARH0oJL9eCnmyZTjS/Q7+
	 386gMtxq7GgMOx4T8n2VVUxlEZk5/AI2d9zTnT5hnGwrNj3PYpT8R4M3jaB0k98ukB2h1XBg0/ac
	 qP/zSf2XP4l3YmPCWUXRZ5QgYgTPWs4295VHqEdkeUR2BEVtl275EpFy+u0v1cB+f9FaAwIMrmj/
	 rgx4vtvSmPdg1WYd4rS/ElahLTEZqjnwZEGont95o4E+RWZVBWrG43RZzyi+4Ec6C8qx3Fh96eeg
	 2/9nJRcWxkUOEHrH9CibUNi0Ouv67Zi2eKMZmqKt6sdqbbaP6vRTTxICZBk09OY3yZ5VbAEA3+4+
	 0KdYjiqm1tbzOpd/miY0a4a/5bwzxYbxjf74RAfoaz3FR56SNI8medYwlpptKFbQGraa4kTub7WG
	 RedkkxR3kq7KJF76S30p5c1IBNpEuZeqwrGnt95aIbwpA21cDKnd6Ji3l8bURT9hEa32tzAPtxYb
	 f8UJuWumiiFM9d9NEMu6JWCxIykreJsoGIbToWkGSe3ssgDusoL5rSt2XszZOUfCIMhm3jRLjV9l
	 9nP6Ly/369mt5mj4Trfd/e1UdTHJIsp2+Bk520/LgvuRP3Oh6grKFOiwpe2bgW85r47pvBhwQ09r
	 diq1Vk4IDodE6UYAb5qUKR+dVZpb11l9bSESmaNcwSkm6OLV3f1wOEcZ0mehVhEV2pWXDDRgQ1+M
	 HHnO7MN5vLiqsTdG4BwXaMyVnjFaohiTbvKqURocgPTHInLZ2KsSWBqsv3K+i1isIHbclB8qP4rA
	 vTpBcyJcoqqYh1XeTzHX7y5pLpcRjUR0JZ4tk/P21fyiBBs92A9sPWB6XRC2uuR2qE3R2z3mEOvN
	 /BhD0+
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
To: Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>
Subject: [PATCH 1/2] tee: avoid phys_addr_t truncation in static protected memory pool
Date: Sun,  6 Dec 2026 19:38:12 +0800
X-OQ-MSGID: <20261206113813.9768-2-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206113813.9768-1-1045704958@qq.com>
References: <20261206113813.9768-1-1045704958@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Action: no action
X-Spamd-Result: default: False [3.50 / 15.00];
	URL_BACKSLASH_PATH(4.00)[64.0.0.0];
	BAYES_HAM(-3.00)[100.00%];
	URL_NUMERIC_IP(3.00)[64.0.0.0];
	R_MISSING_CHARSET(0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[qq.com,quarantine];
	R_DKIM_ALLOW(-0.20)[qq.com:s=s201512];
	R_SPF_ALLOW(-0.20)[+ip4:203.205.221.128/25:c];
	MIME_GOOD(-0.10)[text/plain];
	TO_DN_SOME(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	FREEMAIL_ENVFROM(0.00)[qq.com];
	RCVD_IN_DNSWL_NONE(0.00)[203.205.221.192:from];
	FREEMAIL_FROM(0.00)[qq.com];
	DKIM_TRACE(0.00)[qq.com:+];
	RCPT_COUNT_FIVE(0.00)[6];
	DWL_DNSWL_NONE(0.00)[qq.com:dkim];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FREEMAIL_CC(0.00)[lists.trustedfirmware.org,vger.kernel.org,qq.com];
	NEURAL_HAM(-0.00)[-0.991];
	ASN(0.00)[asn:132203, ipnet:203.205.220.0/23, country:CN];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_COUNT_ONE(0.00)[1];
	FROM_HAS_DN(0.00)[]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: EF19C45528
X-Spamd-Bar: +++
X-MailFrom: 1045704958@qq.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0
Message-ID-Hash: PZ5LH5NJUSDL56CHFAKXH7CF4ZMC7WPG
X-Message-ID-Hash: PZ5LH5NJUSDL56CHFAKXH7CF4ZMC7WPG
X-Mailman-Approved-At: Mon, 07 Dec 2026 08:04:15 +0000
CC: op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, Jingyi Sun <1045704958@qq.com>, stable@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/PZ5LH5NJUSDL56CHFAKXH7CF4ZMC7WPG/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Jingyi Sun via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Jingyi Sun <1045704958@qq.com>
X-Spam: Yes
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_REPLYTO_END_DIGIT,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

tee_protmem_static_pool_alloc() takes a phys_addr_t base address and
registers the pool via gen_pool_add(), then protmem_pool_op_static_alloc()
and protmem_pool_op_static_free() pass physical addresses directly through
gen_pool_alloc() and gen_pool_free().

However, gen_pool tracks addresses as unsigned long (32-bit on 32-bit
kernels) and uses 0 to signal allocation failure. On 32-bit architectures
with a 64-bit phys_addr_t (such as ARM with LPAE), a pool located at or
above 4 GiB has its upper 32 bits silently truncated:
- if the low 32 bits are zero (e.g. 0x100000000), gen_pool_alloc() returns
  0 and allocation fails with -ENOMEM;
- otherwise, phys_to_page(pa) maps an unrelated low-memory page and
  *offs = pa - stp->pa_base underflows.

This was verified on QEMU ARM32 (virt, cortex-a15, ARM_LPAE, 6G) with
"mem=1G@0x40000000 mem=512M@0x140000000": allocating from a pool at
0x140000000 returned 0x40000000 instead.

Register the pool with gen_pool_add_virt() using PAGE_SIZE as a non-zero
synthetic virtual base (matching tee_shm_pool.c), recover the full 64-bit
physical address with gen_pool_virt_to_phys(), and convert back to the
synthetic address on free. Also reject zero-sized or overflowing ranges.

Fixes: c924c65f52c3 ("tee: implement protected DMA-heap")
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 drivers/tee/tee_heap.c | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/drivers/tee/tee_heap.c b/drivers/tee/tee_heap.c
index 007c00156520..db8fb2b69cac 100644
--- a/drivers/tee/tee_heap.c
+++ b/drivers/tee/tee_heap.c
@@ -399,19 +399,21 @@ static int protmem_pool_op_static_alloc(struct tee_protmem_pool *pool,
 					size_t *offs)
 {
 	struct tee_protmem_static_pool *stp = to_protmem_static_pool(pool);
+	unsigned long va;
 	phys_addr_t pa;
 	int ret;
 
-	pa = gen_pool_alloc(stp->gen_pool, size);
-	if (!pa)
+	va = gen_pool_alloc(stp->gen_pool, size);
+	if (!va)
 		return -ENOMEM;
 
 	ret = sg_alloc_table(sgt, 1, GFP_KERNEL);
 	if (ret) {
-		gen_pool_free(stp->gen_pool, pa, size);
+		gen_pool_free(stp->gen_pool, va, size);
 		return ret;
 	}
 
+	pa = gen_pool_virt_to_phys(stp->gen_pool, va);
 	sg_set_page(sgt->sgl, phys_to_page(pa), size, 0);
 	*offs = pa - stp->pa_base;
 
@@ -426,7 +428,9 @@ static void protmem_pool_op_static_free(struct tee_protmem_pool *pool,
 	int i;
 
 	for_each_sgtable_sg(sgt, sg, i)
-		gen_pool_free(stp->gen_pool, sg_phys(sg), sg->length);
+		gen_pool_free(stp->gen_pool,
+			      sg_phys(sg) - stp->pa_base + PAGE_SIZE,
+			      sg->length);
 	sg_free_table(sgt);
 }
 
@@ -465,8 +469,9 @@ struct tee_protmem_pool *tee_protmem_static_pool_alloc(phys_addr_t paddr,
 	struct tee_protmem_static_pool *stp;
 	int rc;
 
-	/* Check it's page aligned */
-	if ((paddr | size) & page_mask)
+	/* Check it's page aligned and fits in gen_pool's synthetic range */
+	if (!size || ((paddr | size) & page_mask) ||
+	    size > ULONG_MAX - PAGE_SIZE)
 		return ERR_PTR(-EINVAL);
 
 	if (!pfn_valid(PHYS_PFN(paddr)))
@@ -482,7 +487,7 @@ struct tee_protmem_pool *tee_protmem_static_pool_alloc(phys_addr_t paddr,
 		goto err_free;
 	}
 
-	rc = gen_pool_add(stp->gen_pool, paddr, size, -1);
+	rc = gen_pool_add_virt(stp->gen_pool, PAGE_SIZE, paddr, size, -1);
 	if (rc)
 		goto err_free_pool;
 
-- 
2.43.0

