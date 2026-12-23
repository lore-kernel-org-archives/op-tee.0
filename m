Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30FDE606A31A
	for <op-tee@archiver.kernel.org>; Wed, 23 Dec 2026 11:23:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=NUWlMUFP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrIz7TKs
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 8665750378
	for <op-tee@archiver.kernel.org>; Wed, 23 Dec 2026 11:23:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1798025001;
	bh=nnrst+EwHUAHI5ctybxMsHYJGaw7jPThPdBLKbq2PGI=;
	h=To:Subject:Date:In-Reply-To:References:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=NUWlMUFPF0HBSBoBUlGscqemPnSptLn2ivRrrjg15APzg0H4dKVgBgrKd7M6/LUzN
	 yPv1o+BF7W7FTnzTl/oCvGzqImZ+91RC+64vqc65/qmItlDMQlPI/yhPko1uJTtHIb
	 c3hDkNh5MiMHaO5C0DVDH7Cei4bouTh04GsqNLSijjPeSGDhJKT/Q41VtHcFEk3paH
	 ArHDcG8mEZjJZ5xecZ93mO/1IUzNUwByCEYA1tKFFNGLv9TppxkkGgc53qX2F9b+sA
	 wJxP0vZVIwT68o5yeNs85fXXGYBUqybp8xeYXLFw0d4zJvZ24Vc1inTShxucRxHLyi
	 hFKpyCLslU2Bg==
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 6291950369
	for <op-tee@lists.trustedfirmware.org>; Wed, 23 Dec 2026 11:22:26 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrIz7TKs;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E081C40274;
	Wed, 23 Dec 2026 11:22:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 563D81F000DE;
	Wed, 23 Dec 2026 11:22:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798024945;
	bh=kVNTyxgpv7qZ68Loiy6f+oLCifJsj52YPMUDnFod53U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GrIz7TKs7nm6jVzyQwlZlmEQaYVMx4/T01HxXiWahWB6XgRPK90Tu2yRcDFz8Lja+
	 GiHg3dKrU77lNHjYX8GXadx2oIPTzV/BmItwlX0DhBAWkw59AuDIqP++0I+ipeuPZr
	 cit1Q6jrf5ZK8YPvr6UTzcXjV85pLQOzRouFFD4VHhvk0RPDQR1Ugla2nSqyb4YS+A
	 FAg8EMiwHXECXjBOsQnhBCJMNa+PDb9yRGgwkifNQwRB+FaCdSKI73m5CSkOUovIyy
	 24sEbEHHhAEtHk+KWkFl3A4Phk9+cleH/YEUdGNNs0/DLvE8wI8AwjMFCFfCIPPJbn
	 eFCSVIvmKzEWw==
To: lee@kernel.org,
	Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
	Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	op-tee@lists.trustedfirmware.org
Subject: [PATCH v2 02/10] tee: qcomtee: Release input objects rather than input buffers on error
Date: Wed, 23 Dec 2026 11:20:29 +0000
Message-ID: <20261223112206.439748-3-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223112206.439748-1-lee@kernel.org>
References: <20261223112206.439748-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-6.50 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	DWL_DNSWL_LOW(-1.00)[kernel.org:dkim];
	R_MISSING_CHARSET(0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	R_SPF_ALLOW(-0.20)[+ip4:172.234.252.31:c];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	MIME_GOOD(-0.10)[text/plain];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	ASN(0.00)[asn:63949, ipnet:172.234.224.0/19, country:SG];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_TLS_LAST(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[9];
	RCVD_COUNT_TWO(0.00)[2];
	DNSWL_BLOCKED(0.00)[172.234.252.31:from];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	DKIM_TRACE(0.00)[kernel.org:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 6291950369
X-Spamd-Bar: ------
Message-ID-Hash: O5PYFNHNMUR7BBVUUTYMVO5GKH7LCHPI
X-Message-ID-Hash: O5PYFNHNMUR7BBVUUTYMVO5GKH7LCHPI
X-MailFrom: lee@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: linux-kernel@vger.kernel.org, stable@vger.kernel.org, Sumit Garg <sumit.garg@oss.qualcomm.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/O5PYFNHNMUR7BBVUUTYMVO5GKH7LCHPI/>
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

When qcomtee_prepare_args() fails inside qcomtee_cb_object_invoke(),
the error path intends to drop references on input objects but uses
qcomtee_arg_for_each_input_buffer() instead of
qcomtee_arg_for_each_input_object().  Because struct qcomtee_arg stores
buffers and objects in a union, this passes buffer pointers to
qcomtee_object_put() and leaks any input objects.

Use qcomtee_arg_for_each_input_object() instead.

Fixes: d6e290837e50 ("tee: add Qualcomm TEE driver")
Closes: https://sashiko.dev/#/bug/linux-72f448a2-7ab4-432a-94c1-5a2820c737f5
Cc: stable@vger.kernel.org
Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Collect Reviewed-by tag from Sumit Garg
 - Rebase onto latest linux-next

 drivers/tee/qcomtee/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/tee/qcomtee/core.c b/drivers/tee/qcomtee/core.c
index 60fe3b5776e3..2f85fbaad4f6 100644
--- a/drivers/tee/qcomtee/core.c
+++ b/drivers/tee/qcomtee/core.c
@@ -661,7 +661,7 @@ static void qcomtee_cb_object_invoke(struct qcomtee_object_invoke_ctx *oic,
 		errno = qcomtee_prepare_args(oic);
 		if (errno) {
 			/* Release any object that arrived as input. */
-			qcomtee_arg_for_each_input_buffer(i, oic->u)
+			qcomtee_arg_for_each_input_object(i, oic->u)
 				qcomtee_object_put(oic->u[i].o);
 
 			break;
-- 
2.98.0.rc2.307.g244b56dba8-goog

