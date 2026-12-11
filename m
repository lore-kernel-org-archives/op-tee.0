Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70782606A31A
	for <op-tee@archiver.kernel.org>; Fri, 11 Dec 2026 10:47:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=RpiiJh3w;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UIh+lcCw
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id C3ADF50377
	for <op-tee@archiver.kernel.org>; Fri, 11 Dec 2026 10:46:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1796986019;
	bh=IdZX9UwgCm881bsfRKs0UszgFLzHHKOqFFpL5RtLRzo=;
	h=To:Subject:Date:In-Reply-To:References:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=RpiiJh3wnaGsHs35D4GuE7/luKCWXxN7sA6OgS8YG/i48LHVuzgKLeOffGs3FLoUE
	 f2jlJCZradHA9u7OMj5bojI7q0FbZbAqh90073nU6okGCZkPVSaEOAbeNw8OFGZaf2
	 M6faxeZOU2clXXsG5OaBmqqQLP+1bmOKrTr4vx9QNuO1SVCBPO/PCX49MfKV9h+fAs
	 7gDexmpfBnycRONWG2hetqriOxtmq+aofC/nxNIlp4Sfg6I+T3UeADu1at5HOuOldK
	 nszrBZO6uAei8iChR+mO75eh897kj9D22dmQJIOw6k8oJfIz+BC2qtIH/dJsXfKGDM
	 6r73SUc5g0hbw==
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id F30B150358
	for <op-tee@lists.trustedfirmware.org>; Fri, 11 Dec 2026 10:43:44 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UIh+lcCw;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B805960CA0
	for <op-tee@lists.trustedfirmware.org>; Fri, 11 Dec 2026 10:43:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 316731F00A04;
	Fri, 11 Dec 2026 10:43:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985824;
	bh=ggRZklYVYJrwMRgHwezdYeNjOtXeXXm+cFD8auFqJRQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UIh+lcCwx+gv/kIhQKqyiWQLs7QD5GP+tEfrlnX/pxkmXcjUn0JPMUEPi7IvNxpjq
	 q5fcoAXeC0vSCivfgi3O6jJVkG6mz6LZElm9BGDDxFLJfYgzHhefev9gGs4OUxvNTa
	 +9gDgRA6TfyUC1C8Vb6SejIwdeu8z9031oF2d+U1BRJxQrPDbYFJft2biQF3Q5xUJI
	 dk5f7Z5YzRNS6HZOTb30ZiiiFljTorshME/1dX61K696pp4GBT7jer51rIJk/nYgVw
	 OJqm/YvyBkmV0coheb5FbvU3otC6kxy0HMLaQCIsditcQ+5iibtl6mIUg+ssKhw7Ks
	 ezOZKPpCPb/9g==
To: lee@kernel.org,
	Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>,
	op-tee@lists.trustedfirmware.org
Subject: [PATCH 10/10] tee: optee: Check tee_shm_get_va() errors in handle_rpc_func_rpmb_frames()
Date: Fri, 11 Dec 2026 10:40:39 +0000
Message-ID: <20261211104200.3403178-11-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211104200.3403178-1-lee@kernel.org>
References: <20261211104200.3403178-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-6.20 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	BAYES_HAM(-3.00)[99.99%];
	MID_CONTAINS_FROM(1.00)[];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	R_SPF_ALLOW(-0.20)[+ip4:172.105.4.254:c];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	RCVD_IN_DNSWL_MED(-0.20)[172.105.4.254:from];
	MIME_GOOD(-0.10)[text/plain];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	ARC_NA(0.00)[];
	ASN(0.00)[asn:63949, ipnet:172.105.0.0/19, country:SG];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	DKIM_TRACE(0.00)[kernel.org:+];
	DNSWL_BLOCKED(0.00)[100.103.45.18:received];
	NEURAL_HAM(-0.00)[-0.999];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	RCPT_COUNT_SEVEN(0.00)[7];
	DWL_DNSWL_BLOCKED(0.00)[kernel.org:dkim];
	FROM_HAS_DN(0.00)[]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: F30B150358
X-Spamd-Bar: ------
Message-ID-Hash: PZ6JICSRSIKPAKOQLU3MZK7TXRHORAYV
X-Message-ID-Hash: PZ6JICSRSIKPAKOQLU3MZK7TXRHORAYV
X-MailFrom: lee@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/PZ6JICSRSIKPAKOQLU3MZK7TXRHORAYV/>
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
 drivers/tee/optee/rpc.c | 4 ++++
 drivers/tee/tee_shm.c   | 2 +-
 2 files changed, 5 insertions(+), 1 deletion(-)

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
diff --git a/drivers/tee/tee_shm.c b/drivers/tee/tee_shm.c
index 4bc1dc0ebf65..1960b8e6269f 100644
--- a/drivers/tee/tee_shm.c
+++ b/drivers/tee/tee_shm.c
@@ -639,7 +639,7 @@ EXPORT_SYMBOL_GPL(tee_shm_free);
  */
 void *tee_shm_get_va(struct tee_shm *shm, size_t offs)
 {
-	if (!shm->kaddr)
+	if (!shm || !shm->kaddr)
 		return ERR_PTR(-EINVAL);
 	if (offs >= shm->size)
 		return ERR_PTR(-EINVAL);
-- 
2.56.1.987.g2ec0ab4260-goog

