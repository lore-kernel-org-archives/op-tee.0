Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DF85606A31A
	for <op-tee@archiver.kernel.org>; Wed, 23 Dec 2026 11:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=XO4n2a3h;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=leIj3lK3
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id B01C65035F
	for <op-tee@archiver.kernel.org>; Wed, 23 Dec 2026 11:26:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1798025209;
	bh=VwfegzcqG5mFl+GhxCWHYOnzX+GT66nhYb8ABsXeKYQ=;
	h=To:Subject:Date:In-Reply-To:References:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=XO4n2a3hWWDa5CvmLhMNYjcso3rWhSEUk2eWBuXZEQXaVGJIQ0/bq/kXfNhw9Ih7/
	 81Bzxr1/HFyS+qxUprQcyj9O7M5HLEmxOIrV8aXjMauMcBkiQfnAICaih/CM4YRvi8
	 fysbryUSC8V/v3g01etswSyfru81TpEBE25ROlA44gYLJbBzEdO1+YByIclb6r64Ra
	 57d5KXU/f4pIBXCn2eKPYWmzs2skS0noYG30BS9WfpYCWrEg/mLoUz4muDKbBvkrUP
	 YYTAZ4081vaWspXHARvXdeV9CW3eMDYm/t7JSCkQZGQgvRk8DkNGr5yYQ4B7ajUXwL
	 WF2I61rgMWfUA==
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 9919B50351
	for <op-tee@lists.trustedfirmware.org>; Wed, 23 Dec 2026 11:23:50 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=leIj3lK3;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1CD924094E;
	Wed, 23 Dec 2026 11:23:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8FAF1F000D9;
	Wed, 23 Dec 2026 11:23:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798025030;
	bh=vs7g1FQ2YyiesCmJiEjoQYrvkvVmUarVMtG9pH5CjIY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=leIj3lK3gZOhVXXgCG9dmyX+8ChCOqsQZW65SqxFeTbsTBgN92UBkLUFNh15TX2EB
	 CD/TF1xTkoYvhFLWWvNOj9nIHCAmvd2b0F6jwGYyN36HLoM1TzXZ9H1xMoV5WZNNHZ
	 +x63vgdriAW6qifnw/RVY9VwE4Y2qwhrBa6oynLMPgCj/HYJyDl0DLm106Nals4Yq1
	 UntfZov80PdvoC9OnI8sMd2Y0YevmYw2scJXZ2HhL5gx0LBdsrWryjTFF59bu6Dty6
	 LwK5w/OodKlm+0IezDBX+W06qKkYrHBWRN4+LHj0mrDtNjh8v/fTG+cFQDH7PNfoQk
	 xkqS64lnv2pCw==
To: lee@kernel.org,
	Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Andreas Dannenberg <dannenberg@ti.com>,
	=?UTF-8?q?Javier=20Gonz=C3=A1lez?= <javier@javigon.com>,
	op-tee@lists.trustedfirmware.org
Subject: [PATCH v2 09/10] tee: Guard against NULL shm in tee_shm_get_va()
Date: Wed, 23 Dec 2026 11:20:36 +0000
Message-ID: <20261223112206.439748-10-lee@kernel.org>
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
	RCPT_COUNT_SEVEN(0.00)[8];
	RCVD_COUNT_TWO(0.00)[2];
	DNSWL_BLOCKED(0.00)[172.234.252.31:from,100.103.45.18:received];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	DKIM_TRACE(0.00)[kernel.org:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 9919B50351
X-Spamd-Bar: ------
Message-ID-Hash: PQWGRD2FN7G7RLNZMUKQBNACDJWBNDVS
X-Message-ID-Hash: PQWGRD2FN7G7RLNZMUKQBNACDJWBNDVS
X-MailFrom: lee@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/PQWGRD2FN7G7RLNZMUKQBNACDJWBNDVS/>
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

tee_shm_get_va() dereferences shm->kaddr without checking whether shm
is NULL.  Callers such as handle_rpc_func_rpmb_probe_next() and
handle_rpc_func_rpmb_frames() can pass a NULL shared memory pointer
when an RPC parameter carries no valid shm, resulting in a NULL pointer
dereference.

Return ERR_PTR(-EINVAL) when shm is NULL.

Fixes: 967c9cca2cc5 ("tee: generic TEE subsystem")
Closes: https://sashiko.dev/#/bug/linux-29ab5659-1ca8-483f-b1fc-1515c3e50068
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Split out from v1 patch 10 as a standalone TEE core fix with its own
   Fixes tag

 drivers/tee/tee_shm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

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
2.98.0.rc2.307.g244b56dba8-goog

