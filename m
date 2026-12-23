Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4622D606A33D
	for <op-tee@archiver.kernel.org>; Wed, 23 Dec 2026 11:24:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=ENg+TQBQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lM7v5jSH
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 97F6A4D9C0
	for <op-tee@archiver.kernel.org>; Wed, 23 Dec 2026 11:24:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1798025091;
	bh=a3+bxFDQj7Y+Thfi2WojhILaGvQ5PA3xhX5ZxI+x98g=;
	h=To:Subject:Date:In-Reply-To:References:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=ENg+TQBQZUxyxKRXwKG0C9tShzeXNG2PChyX07k3YElHVCbX99v7bgyeOJDhruJTN
	 aSpOIX9l0Keg9hoHvt3dmidp4pC27X7n1XoG+VJF6D6h7bIZPE19tQNq02Nmpme6FR
	 bCG3uTOPo19JzuH+hTqlwKDRYMUIdBddkDRNggd5EPU008GW03OqKo4kbf6JwFLnfY
	 ZUt+8XbhZG88nyNuLGZnfGZcnMcqYfzSdoSiOeVtEmIrpyVt0zpYqgLtmqPlKZQjJn
	 TPx3O+depUiIzMpmdHfKVWKnCmU9vIUTZfRIcnzbbAUKn4JsvzbbWAOUM6LnY5dYSE
	 qfFnWIl4f435A==
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id D4A1650386
	for <op-tee@lists.trustedfirmware.org>; Wed, 23 Dec 2026 11:22:59 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lM7v5jSH;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 561EF43DF9;
	Wed, 23 Dec 2026 11:22:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2AAE1F000D9;
	Wed, 23 Dec 2026 11:22:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798024979;
	bh=7Vl2SeyDFrwOjQvC6ESdvd3AdUlcfvo3BOmpbTOu6ek=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lM7v5jSHZs3SiEscABfgGXkDmBPjmhcTmvWczGi3axjBqZ1qcT4lq14FSxgjM7B5W
	 2xJskvBoSc5JWk7CbTGO78/P1I4gEWhbG3g76YBk6T4ddhkKU6wiWbA9cbpItFpt84
	 vzh2++9ZG77ibgDPS0H38BKpyJqlpFC7PKJ2cv+6VGrhpW6uM7ktkPD597Z1BcfUmQ
	 4mEvu4QWLyVlAEbZtzk5DhoF64BOCCxVJxKfTc5sjoKKmtv529egkJKd9ubBJoF8Sq
	 bZqaTB2NH/zr/UV+JwFynp5b6uEmw9DImCR3vGz8164h05DZJ/l9y5iefZ+xZ7nOUE
	 rNxbXi6vyv8QA==
To: lee@kernel.org,
	Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
	Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	op-tee@lists.trustedfirmware.org
Subject: [PATCH v2 05/10] tee: qcomtee: Release callback input object references on early invoke validation errors
Date: Wed, 23 Dec 2026 11:20:32 +0000
Message-ID: <20261223112206.439748-6-lee@kernel.org>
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
	DNSWL_BLOCKED(0.00)[100.103.45.18:received,172.234.252.31:from];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	DKIM_TRACE(0.00)[kernel.org:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: D4A1650386
X-Spamd-Bar: ------
Message-ID-Hash: UFTKX6FUACC2Y5AHXZTP3Z3PURHUQSPD
X-Message-ID-Hash: UFTKX6FUACC2Y5AHXZTP3Z3PURHUQSPD
X-MailFrom: lee@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: linux-kernel@vger.kernel.org, stable@vger.kernel.org, Sumit Garg <sumit.garg@oss.qualcomm.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/UFTKX6FUACC2Y5AHXZTP3Z3PURHUQSPD/>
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

Callers such as qcomtee_object_invoke() transfer ownership of QTEE
input object references in u to qcomtee_object_do_invoke(), relying on
it to release them via qcomtee_qtee_objects_put().  The three early
-EINVAL checks in qcomtee_object_do_invoke() return without calling
qcomtee_qtee_objects_put(u), leaking those references.

Call qcomtee_qtee_objects_put(u) on the early validation error paths
before returning -EINVAL.

Fixes: d6e290837e50 ("tee: add Qualcomm TEE driver")
Closes: https://sashiko.dev/#/bug/linux-37b1a606-d2f0-411f-bc35-04267b8f4624
Cc: stable@vger.kernel.org
Acked-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Collect Acked-by tag from Sumit Garg
 - Rebase onto latest linux-next

 drivers/tee/qcomtee/core.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/tee/qcomtee/core.c b/drivers/tee/qcomtee/core.c
index 2d9bc70bd8db..37fc381a2f7a 100644
--- a/drivers/tee/qcomtee/core.c
+++ b/drivers/tee/qcomtee/core.c
@@ -904,19 +904,23 @@ int qcomtee_object_do_invoke(struct qcomtee_object_invoke_ctx *oic,
 {
 	/* User can not set bits used by transport. */
 	if (op & ~QCOMTEE_MSG_OBJECT_OP_MASK)
-		return -EINVAL;
+		goto err_put;
 
 	/* User can only invoke QTEE hosted objects. */
 	if (typeof_qcomtee_object(object) != QCOMTEE_OBJECT_TYPE_TEE &&
 	    typeof_qcomtee_object(object) != QCOMTEE_OBJECT_TYPE_ROOT)
-		return -EINVAL;
+		goto err_put;
 
 	/* User cannot directly issue these operations to QTEE. */
 	if (op == QCOMTEE_MSG_OBJECT_OP_RELEASE ||
 	    op == QCOMTEE_MSG_OBJECT_OP_RETAIN)
-		return -EINVAL;
+		goto err_put;
 
 	return qcomtee_object_do_invoke_internal(oic, object, op, u, result);
+
+err_put:
+	qcomtee_qtee_objects_put(u);
+	return -EINVAL;
 }
 
 /**
-- 
2.98.0.rc2.307.g244b56dba8-goog

