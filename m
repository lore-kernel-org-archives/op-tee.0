Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 796AB606A31A
	for <op-tee@archiver.kernel.org>; Wed, 23 Dec 2026 11:27:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=Sx+BONVF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHulufjv
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id D11885035F
	for <op-tee@archiver.kernel.org>; Wed, 23 Dec 2026 11:27:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1798025238;
	bh=4W7234VTlQRHPYdIIJ+y+eEnHHPYNHmgMzyzztMJZxw=;
	h=To:Subject:Date:In-Reply-To:References:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=Sx+BONVFvErV5o9LPa2c1do2hJiZoExom9OzuhIL5WtyFeBAb+jSEOLkjz954tiQK
	 nw4hxkNOc5qcsEeW/HyZdzIvEcQUMjeDEuI2qFO2l/oFHz3676Es4EvK4diCl39kB6
	 oPJWQ3u5djIf+ljV/ct+bPa9F7+gNVt1xakRAAJV1VGCLh/Z6D2Nd74krTSf4ECuzV
	 24PSerSbdDXRnj/dQ6qxJJlQte1q+4Rgyx/GR5Qsd/4aR6PM5xTl+AcmAvOMe78LdT
	 1zBqErPPylxidXRNwTZSMzr2a3jKHMCH0NqwVGvLl7vwMkemz7vTDLOCW3wS+7Ho8y
	 Pje5dxPemI3WA==
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 8F62F5032C
	for <op-tee@lists.trustedfirmware.org>; Wed, 23 Dec 2026 11:23:57 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHulufjv;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 565A26146A
	for <op-tee@lists.trustedfirmware.org>; Wed, 23 Dec 2026 11:23:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D640D1F000DA;
	Wed, 23 Dec 2026 11:23:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798025037;
	bh=6q7MplAf7ZD03vP3tKHXZCWITbifZBXKiHQSzne8Cd4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MHulufjvJ7Mco8q/XEV5SO9O5OTC8KYZLVqdJeopp3KiM7uO3nv5u5MEdnIXdNqLu
	 /4yIzvWsO/c1dlgw9/ahQRL+9I8FG97bzVCC21bR8VinKagywzF1yrxeX7Ww03UMny
	 1NCBzrxxPA1s+MWhUwPhXm8RHLRA59uuc7cWQlPBPTUgB1U0zHzZmN3ZbbFeaqf6qn
	 J1M2+SxagHkv0qB8s0DAI6hHfz2rbzWj11APHcBxOA5ZsA2Hu8oEIqmGIbbeJA8z//
	 ZY2Pv2atQee8UJaXw5NdlBMYS9HYZNSBOCq4ppDCnIglyaP622BlstuB5LJEsLleUT
	 lZlg5UwQ0lbVA==
To: lee@kernel.org,
	Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>,
	op-tee@lists.trustedfirmware.org
Subject: [PATCH v2 10/10] tee: optee: Check tee_shm_get_va() errors in handle_rpc_func_rpmb_frames()
Date: Wed, 23 Dec 2026 11:20:37 +0000
Message-ID: <20261223112206.439748-11-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223112206.439748-1-lee@kernel.org>
References: <20261223112206.439748-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-6.50 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	BAYES_HAM(-3.00)[99.99%];
	MID_CONTAINS_FROM(1.00)[];
	DWL_DNSWL_LOW(-1.00)[kernel.org:dkim];
	R_MISSING_CHARSET(0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	R_SPF_ALLOW(-0.20)[+ip4:172.105.4.254:c];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ASN(0.00)[asn:63949, ipnet:172.105.0.0/19, country:SG];
	TO_DN_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[7];
	DNSWL_BLOCKED(0.00)[100.103.45.18:received,172.105.4.254:from];
	RCVD_COUNT_TWO(0.00)[2];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_TLS_LAST(0.00)[];
	DKIM_TRACE(0.00)[kernel.org:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 8F62F5032C
X-Spamd-Bar: ------
Message-ID-Hash: QCJNEUXMIEJSUOBUUL7WXW6ETLIQJZ4L
X-Message-ID-Hash: QCJNEUXMIEJSUOBUUL7WXW6ETLIQJZ4L
X-MailFrom: lee@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/QCJNEUXMIEJSUOBUUL7WXW6ETLIQJZ4L/>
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

handle_rpc_func_rpmb_frames() passes the pointers returned by
tee_shm_get_va() directly to rpmb_route_frames() without checking
IS_ERR().  If an RPC parameter carries an invalid shared memory offset
or NULL shm, an error pointer is dereferenced.

Check IS_ERR(p0) and IS_ERR(p1) and return TEEC_ERROR_BAD_PARAMETERS,
matching handle_rpc_func_rpmb_probe_next().

Fixes: f0c8431568ee ("optee: probe RPMB device using RPMB subsystem")
Closes: https://sashiko.dev/#/bug/linux-29ab5659-1ca8-483f-b1fc-1515c3e50068
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Split the tee_shm_get_va() NULL check into patch 9, leaving this
   patch focused on checking tee_shm_get_va() errors in
   handle_rpc_func_rpmb_frames()
 - Rebase onto latest linux-next

 drivers/tee/optee/rpc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/tee/optee/rpc.c b/drivers/tee/optee/rpc.c
index b0ed4cb49452..4e06ac9250bf 100644
--- a/drivers/tee/optee/rpc.c
+++ b/drivers/tee/optee/rpc.c
@@ -393,6 +393,10 @@ static void handle_rpc_func_rpmb_frames(struct tee_context *ctx,
 			    params[0].u.memref.shm_offs);
 	p1 = tee_shm_get_va(params[1].u.memref.shm,
 			    params[1].u.memref.shm_offs);
+	if (IS_ERR(p0) || IS_ERR(p1)) {
+		arg->ret = TEEC_ERROR_BAD_PARAMETERS;
+		goto out;
+	}
 	if (rpmb_route_frames(rdev, p0, params[0].u.memref.size, p1,
 			      params[1].u.memref.size)) {
 		arg->ret = TEEC_ERROR_BAD_PARAMETERS;
-- 
2.98.0.rc2.307.g244b56dba8-goog

