Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9EAA606A31A
	for <op-tee@archiver.kernel.org>; Fri, 11 Dec 2026 10:44:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=EkqxclW6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WzFDK2+8
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 0239E50369
	for <op-tee@archiver.kernel.org>; Fri, 11 Dec 2026 10:44:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1796985847;
	bh=sBfsXdbLUGGoFj9bJ+8HnuCLrXEiBJLELh+9KZK/Dyk=;
	h=To:Subject:Date:In-Reply-To:References:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=EkqxclW6fPG8TMvBFJYbQ59gry5Q44WYWYHOCLvWkDoWZ30yH94A/L9SGr5yEeOsz
	 lA0goNEdjG9wmH68tyu7XkcgdoT9cBGrKCV9eV7e/MZwcG5NoZHpF3/bHqfEAqpcd4
	 Ok/pokXMtiQZdia3gM5QuO8earbCAVw6qhJ+k4JNCH4ODYHft+M6nCd1o6e8aYuZiX
	 d+ktigIoIl5ZVGwfgw3So3yoMucie/qgJgmCiNqbjuSjggQncdUHBgfUqAnUSXY+Om
	 VBYsP4nCjc8WV7M2qDXIuKafrthVYuyjeAA+v0PobaJLLAD48gHq994xF5htYwD1RO
	 5e8h93CgQexJg==
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id F03BE50373
	for <op-tee@lists.trustedfirmware.org>; Fri, 11 Dec 2026 10:42:34 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WzFDK2+8;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7626742E1B;
	Fri, 11 Dec 2026 10:42:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBA291F0093B;
	Fri, 11 Dec 2026 10:42:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985754;
	bh=HzD0KDVvoXscuLS9fpyIEyBkjhP5WyZEMYkTtlib/pE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WzFDK2+8Trn237Jg12tyB4laNEb2wJmhN7MhXBBs94YIMGimsUPkK6oa7fokBY5MB
	 1ZPyTKv/GKcOuVbAbyELtvgCCS/1DPwTZEsw3sniGnO4wjzO5ESesLq6Qk52zFKnN9
	 V7VHPrh0cRQewzC9hK3I18zK1lqoen3vA586VT8hYHKElHYz+kES8MtB34Ved/8WhL
	 ll4BMlLqeZfLEmdIMmmxpuJPHF6gL9Fmq+ikRXwrUX+S1KB+0IKqye+5w+cfCTeqWV
	 IeLutnQuG2H342opZwnv9BH38Hlp+cSAdYw/JaNp6aW+QIuKJVBNfuJjFsR2G3l6jV
	 jEHNE2ROgPKqA==
To: lee@kernel.org,
	Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
	Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	op-tee@lists.trustedfirmware.org
Subject: [PATCH 04/10] tee: qcomtee: Defer tee_device_register() until probe initialisation completes
Date: Fri, 11 Dec 2026 10:40:33 +0000
Message-ID: <20261211104200.3403178-5-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211104200.3403178-1-lee@kernel.org>
References: <20261211104200.3403178-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-5.60 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	BAYES_HAM(-3.00)[99.99%];
	MID_CONTAINS_FROM(1.00)[];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	R_MISSING_CHARSET(0.50)[];
	R_SPF_ALLOW(-0.20)[+ip4:172.234.252.31:c];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_IN_DNSWL_LOW(-0.10)[172.234.252.31:from];
	TO_DN_SOME(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ASN(0.00)[asn:63949, ipnet:172.234.224.0/19, country:SG];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	NEURAL_HAM(-0.00)[-0.992];
	DWL_DNSWL_BLOCKED(0.00)[kernel.org:dkim];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[8];
	RCVD_COUNT_TWO(0.00)[2];
	DNSWL_BLOCKED(0.00)[100.103.45.18:received];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	DKIM_TRACE(0.00)[kernel.org:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: F03BE50373
X-Spamd-Bar: -----
Message-ID-Hash: RW6WZYKYZ6R43JMQH2URP6ZF55ZDJGNQ
X-Message-ID-Hash: RW6WZYKYZ6R43JMQH2URP6ZF55ZDJGNQ
X-MailFrom: lee@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/RW6WZYKYZ6R43JMQH2URP6ZF55ZDJGNQ/>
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

qcomtee_probe() registers qcomtee->teedev before allocating
qcomtee->wq, opening qcomtee->ctx, initialising
qcomtee->xa_local_objects, and querying the QTEE version.  If user
space opens the device during that window, ioctls can dereference the
uninitialised workqueue or xarray.

Register qcomtee->teedev only after all driver state is initialised,
and close qcomtee->ctx on the registration error path.

Fixes: d6e290837e50 ("tee: add Qualcomm TEE driver")
Closes: https://sashiko.dev/#/bug/linux-3f8363f0-a31c-45d7-93bd-4688fa9eb7f1
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/tee/qcomtee/call.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/tee/qcomtee/call.c b/drivers/tee/qcomtee/call.c
index c891226fb626..bc8c8aa02bda 100644
--- a/drivers/tee/qcomtee/call.c
+++ b/drivers/tee/qcomtee/call.c
@@ -726,10 +726,6 @@ static int qcomtee_probe(struct platform_device *pdev)
 
 	qcomtee->teedev = teedev;
 	qcomtee->pool = pool;
-	err = tee_device_register(qcomtee->teedev);
-	if (err)
-		goto err_unreg_teedev;
-
 	platform_set_drvdata(pdev, qcomtee);
 	/* Start async wq. */
 	async_wq = alloc_ordered_workqueue("qcomtee_wq", 0);
@@ -757,6 +753,10 @@ static int qcomtee_probe(struct platform_device *pdev)
 				      QCOMTEE_FEATURE_VER_OP_GET_QTEE_ID,
 				      &qcomtee->qtee_version);
 
+	err = tee_device_register(qcomtee->teedev);
+	if (err)
+		goto err_close_ctx;
+
 	pr_info("QTEE version %u.%u.%u\n",
 		QTEE_VERSION_GET_MAJOR(qcomtee->qtee_version),
 		QTEE_VERSION_GET_MINOR(qcomtee->qtee_version),
@@ -764,6 +764,8 @@ static int qcomtee_probe(struct platform_device *pdev)
 
 	return 0;
 
+err_close_ctx:
+	teedev_close_context(qcomtee->ctx);
 err_dest_wq:
 	destroy_workqueue(qcomtee->wq);
 err_unreg_teedev:
-- 
2.56.1.987.g2ec0ab4260-goog

