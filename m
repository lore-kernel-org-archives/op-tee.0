Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB723606A33F
	for <op-tee@archiver.kernel.org>; Tue, 22 Dec 2026 16:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=GnHAsrgG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3Ph3iP9
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 438105035E
	for <op-tee@archiver.kernel.org>; Tue, 22 Dec 2026 16:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1797957608;
	bh=4BGXNwZWedu46cK3C41ITeX4hYi/5Odmi5esObPcGok=;
	h=Date:Subject:To:CC:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From:Reply-To:From;
	b=GnHAsrgG9HqtAEQ7ZneF51a45WFMEGtRqkMBJkZu1xKuBnXf8cO6alKRJthq0U6X1
	 OadJvpISx64b0kZyn9Hi1Y2TZEnZYICtsIZ73dc6h2ZHNNTG5Z0hWkKGSC6kXBEDrG
	 3aBb3sZHbAbcg1fd2yc4q/oPkTeNY9uc0k/F3Q1Q6yIXUmSL06jWmqabpXoIB04dQQ
	 bATw+a3v4M/tZf166/mH8tF9etwI/vlrI+CznhF/WkYgFONmHBoc+7DBkP3dwycvlL
	 SRwSqWJlJg4aVI4NticHc2uFzfJl9L+tuU4Xi1RrcH+NmgIEN3f1vK6Jip5rcQqfgB
	 ewTfwxUt/xmbw==
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id EB257443E6
	for <op-tee@lists.trustedfirmware.org>; Tue, 22 Dec 2026 16:40:02 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3Ph3iP9;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 34D1F61D2E;
	Tue, 22 Dec 2026 16:40:02 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797957601;
	b=gFpjxCrJDQ5vJPM2yTvLHM5jlv6nCktJDl4IJECgg+g0ezvDPXHAqYXi6YGejtaL4tpw
	 5dYXLKF2OT82LjkGcCpS+0txic3S+r492iDwGXgg3JHKFPP9Zbso5rRnlPPIPSx6vlJyp
	 GbZ135PeryxXmdm/uhhtstNQ7MfRC7pGKTDFrFu7+EfMF9txO6Tp9k0PTqM4EtLAeIjAp
	 QldLn8bFEnf+nxskOspT1PqJHuF2e8N8ps3X2cfRw5R6pSOnVQtQu+V40ySkImvU+G3Wd
	 gsI1Ut8GxKe65OMC3bj7H2iPJw0+swrWzV58rkT5+++DdpcpjyWj8pW7jl1vxWqX2ag==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797957601;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bDGih+SAw7GT2tZoiPCFGfIHbCESV9HdG46ZCjR1LwY=;
	b=TMXltfm7UWo1LaI6H5GA45vpiTgcyxvi7tCNWIdZms/mU+a2ULXVLxej/QGG1ivoLKsZ
	 11A+HWmctv03GwcSOuElApUeSwO8YSTosstkzx8q69y8v4ejcSAtHKjUyIQ9Yw6T1UiC+
	 yaW/dQs2uyI82qzNzWtVbZ3VlAiCLqp6824KByS5+zd3ARs5d53ikDuD3qQxPijJybDez
	 DJpG58PTRu9yk6ukc/QEu0a+GgYheJHO+Mh/s8wMvWyIieVxGtujESexpmV7Ay1235fvl
	 ZFvYkVIYYxF5u7w19Qhug/9gpd/KoxqYjV3IDipk3CS78TowgKsboVx90VGd2dhUg7w==
ARC-Authentication-Results: i=1; smtp.kernel.org;
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3CC721F000D9;
	Tue, 22 Dec 2026 16:40:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957601;
	bh=bDGih+SAw7GT2tZoiPCFGfIHbCESV9HdG46ZCjR1LwY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=f3Ph3iP9C1aLvmOJvtVcssFRBlrzxscFr+mgW0gT8EmPD0pS60AFO28fIcvwoZGUH
	 W4cDUWrd3OfrMEHDTtrrTN2Mnglw1ylVlxW3/aromd5e4pMIFcxIfSpNnxwEy996/j
	 Ei5yGyBE4AZGdEci8hnMvNDNMheiFie6opo+rhjMNnxNovlAvX01zJU3XT9wWAnxnV
	 o+7UMeDimOaTPFBq0EMF59dqgvDwX1FMpAuXAh/plhoxLutoHaXZSh/5vN5rDl2Yio
	 oZIiogziNdl9j0xCxdkiSR+zY+qTPZMvTqIsBs/7ytZPQwbBKzIXU2PCAzxB6X4f+L
	 WThp8XSqbnRqQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A98CD568AE;
	Tue, 22 Dec 2026 16:40:00 +0000 (UTC)
Date: Tue, 22 Dec 2026 18:39:59 +0200
Subject: [PATCH RFC] tee: qcomtee: Allow shared memory above MAX_PAGE_ORDER
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-fix-qcomtee-contig-v1-1-9714b986324d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyMD3bTMCt3C5PzcktRU3eT8vJLMdF1zo1QLM2MDExPLZEMloMaColS
 gKrCh0UpBbs5KsRDB4tKkrNTkEpBxSrW1AH2mC0t7AAAA
X-Change-ID: 20261220-fix-qcomtee-contig-72e8630449c1
To: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
 Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797957600; l=5756;
 i=andreilucianbogza@gmail.com; s=20261220; h=from:subject:message-id;
 bh=zYILkX87fvV0JbiTA6kZD+Wk4DkE9JDOqJXs3D7kjwU=;
 b=RcY7XdRs+dfpwu3FERPtvna45ncQDpUb4Ky49AEVlViqouWepHMROEZLXRGbdKa4TEhhTJjD/
 An40s4Is6BYCJwbhbebpspK5Kin0s1/SDOufU/Qw6Fj7gTgmocRttvW
X-Developer-Key: i=andreilucianbogza@gmail.com; a=ed25519;
 pk=gSjsIM/k6grqTsVb+qCdydHCwYH5Q8QbPmETmkF3BvE=
X-Endpoint-Received: by B4 Relay for andreilucianbogza@gmail.com/20261220
 with auth_id=1941
X-Original-From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
Content-Transfer-Encoding: 7bit
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-6.00 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	BAYES_HAM(-3.00)[100.00%];
	FREEMAIL_REPLYTO_NEQ_FROM(2.00)[];
	ARC_ALLOW(-1.00)[kernel.org:s=arc20260519:i=1];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	R_SPF_ALLOW(-0.20)[+ip4:172.105.4.254];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	MIME_GOOD(-0.10)[text/plain];
	TAGGED_FROM(0.00)[andreilucianbogza.gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_THREE(0.00)[3];
	TO_DN_SOME(0.00)[];
	REPLYTO_DOM_NEQ_FROM_DOM(0.00)[];
	FREEMAIL_CC(0.00)[vger.kernel.org,lists.trustedfirmware.org,gmail.com];
	REPLYTO_DOM_NEQ_TO_DOM(0.00)[];
	ALIAS_RESOLVED(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FREEMAIL_REPLYTO(0.00)[gmail.com];
	NEURAL_HAM(-0.00)[-1.000];
	RCPT_COUNT_SEVEN(0.00)[7];
	DWL_DNSWL_BLOCKED(0.00)[kernel.org:dkim];
	DKIM_TRACE(0.00)[kernel.org:+];
	ASN(0.00)[asn:63949, ipnet:172.105.0.0/19, country:SG];
	HAS_REPLYTO(0.00)[andreilucianbogza@gmail.com]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: EB257443E6
X-Spamd-Bar: ------
Message-ID-Hash: WBC2A6FZMUMTCG6GXCWZ74PUQZJXIRRO
X-Message-ID-Hash: WBC2A6FZMUMTCG6GXCWZ74PUQZJXIRRO
X-MailFrom: devnull+andreilucianbogza.gmail.com@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/WBC2A6FZMUMTCG6GXCWZ74PUQZJXIRRO/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Andrei-Lucian Bogza via B4 Relay via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: andreilucianbogza@gmail.com, Andrei-Lucian Bogza via B4 Relay <devnull+andreilucianbogza.gmail.com@kernel.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>

QTEE takes a memory object as one physically contiguous range, which the
driver registers as an SHM bridge. TEE_IOC_SHM_ALLOC buffers therefore
come from tee_dyn_shm_alloc_helper() and alloc_pages_exact(), which
cannot serve anything above MAX_PAGE_ORDER, 4 MiB with 4K pages.

The QSEECom compatible app loader takes the whole trusted application
image in one memory object, so an application larger than that cannot be
loaded: the allocation fails with -ENOMEM.

Take buffers above MAX_PAGE_ORDER from alloc_contig_pages(). Smaller
buffers keep the page allocator path. Without CONFIG_CONTIG_ALLOC the
large request still fails with -ENOMEM, as before.

Signed-off-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
---
A trusted application larger than 4 MiB cannot be loaded through the
qcomtee driver: the QSEECom compatible app loader wants the whole image
in one memory object, and TEE_IOC_SHM_ALLOC cannot allocate more than
MAX_PAGE_ORDER. The fingerprint application of the Motorola Edge 50 Pro
(SM7550) is 15 MB.

This patch takes such buffers from alloc_contig_pages(). It works on the
phone, but I am not sure it is the allocator you want, hence the RFC.
The questions I have:

1. alloc_contig_pages() can fail once memory is fragmented. For an
   application loaded at boot that has not been a problem here, but it
   is not a guarantee. Is that acceptable, or should large buffers come
   from a reserved CMA region?

2. Should this be in tee_dyn_shm_alloc_helper() instead of the qcomtee
   pool, so that other users of the helper get it too?

3. Or should user space allocate the buffer from a CMA dma-heap and pass
   it with TEE_IOC_SHM_REGISTER_FD? As far as I can see that does not
   work for qcomtee today: a memory object needs shm->paddr, which
   tee_shm_register_fd() only fills in for the TEE's own heaps.

For reference, this is what I found in the sources Motorola published
for this phone (release U2UM34.27-38-5: kernel, device tree and the
securemsm drivers). The device tree reserves two reusable CMA regions,
24 MiB and 32 MiB, and exposes them as the "qcom,qseecom" and
"qcom,qseecom-ta" dma-heaps. The qseecom driver takes the application
image as a dma-buf fd from user space. The in-kernel loader in smcinvoke
takes its buffer from the SHM bridge pool, which is 4 MiB by default.
That looks like option 3 with a reserved region, although I cannot see
which heap the closed user space actually uses.

A request above MAX_PAGE_ORDER currently also triggers the page
allocator warning; that is addressed separately in [1].

Tested on a Motorola Edge 50 Pro with v7.4-rc5 plus SM7550 support that
is not upstream yet: the 15 MB application loads through
TEE_IOC_SHM_ALLOC and the app loader, and fingerprint unlock works.
Built with W=1, with and without CONFIG_CONTIG_ALLOC.

The patch and this text were written with the help of an AI coding
assistant (Claude, from Anthropic). I reviewed and tested them.

[1] https://lore.kernel.org/r/20261026150345.284404-1-g.osokin@auroraos.dev
---
 drivers/tee/qcomtee/shm.c | 59 ++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 58 insertions(+), 1 deletion(-)

diff --git a/drivers/tee/qcomtee/shm.c b/drivers/tee/qcomtee/shm.c
index b67909ef3f46..e0ba6e084da6 100644
--- a/drivers/tee/qcomtee/shm.c
+++ b/drivers/tee/qcomtee/shm.c
@@ -114,15 +114,72 @@ static int qcomtee_shm_unregister(struct tee_context *ctx, struct tee_shm *shm)
 	return 0;
 }
 
+/*
+ * QTEE takes a memory object as one physically contiguous range. A buffer
+ * above MAX_PAGE_ORDER, e.g. a trusted application image passed to an app
+ * loader, cannot come from the page allocator, so take it from the
+ * contiguous memory allocator.
+ */
+#ifdef CONFIG_CONTIG_ALLOC
+static int qcomtee_shm_alloc_contig(struct tee_shm *shm, size_t size)
+{
+	unsigned long nr_pages = PFN_UP(size);
+	struct page *page;
+	int ret;
+
+	page = alloc_contig_pages(nr_pages, GFP_KERNEL | __GFP_NOWARN,
+				  numa_node_id(), NULL);
+	if (!page)
+		return -ENOMEM;
+
+	shm->kaddr = page_address(page);
+	shm->paddr = page_to_phys(page);
+	shm->size = nr_pages * PAGE_SIZE;
+	memset(shm->kaddr, 0, shm->size);
+
+	ret = qcomtee_shm_register(shm->ctx, shm, NULL, nr_pages,
+				   (unsigned long)shm->kaddr);
+	if (ret) {
+		free_contig_range(page_to_pfn(page), nr_pages);
+		shm->kaddr = NULL;
+	}
+
+	return ret;
+}
+
+static void qcomtee_shm_free_contig(struct tee_shm *shm)
+{
+	qcomtee_shm_unregister(shm->ctx, shm);
+	free_contig_range(PHYS_PFN(shm->paddr), PFN_DOWN(shm->size));
+	shm->kaddr = NULL;
+}
+#else
+static int qcomtee_shm_alloc_contig(struct tee_shm *shm, size_t size)
+{
+	return -ENOMEM;
+}
+
+static void qcomtee_shm_free_contig(struct tee_shm *shm)
+{
+}
+#endif
+
 static int pool_op_alloc(struct tee_shm_pool *pool, struct tee_shm *shm,
 			 size_t size, size_t align)
 {
+	if (get_order(size) > MAX_PAGE_ORDER)
+		return qcomtee_shm_alloc_contig(shm, size);
+
 	return tee_dyn_shm_alloc_helper(shm, size, align, qcomtee_shm_register);
 }
 
 static void pool_op_free(struct tee_shm_pool *pool, struct tee_shm *shm)
 {
-	tee_dyn_shm_free_helper(shm, qcomtee_shm_unregister);
+	/* shm->size is the request rounded up to a page: the same order. */
+	if (get_order(shm->size) > MAX_PAGE_ORDER)
+		qcomtee_shm_free_contig(shm);
+	else
+		tee_dyn_shm_free_helper(shm, qcomtee_shm_unregister);
 }
 
 static void pool_op_destroy_pool(struct tee_shm_pool *pool)

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261220-fix-qcomtee-contig-72e8630449c1

Best regards,
--  
Andrei-Lucian Bogza <andreilucianbogza@gmail.com>


