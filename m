Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5462C606A31A
	for <op-tee@archiver.kernel.org>; Fri, 11 Dec 2026 10:43:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=xAh8iSxh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NzbQXVjA
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id A9F6E50379
	for <op-tee@archiver.kernel.org>; Fri, 11 Dec 2026 10:43:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1796985790;
	bh=61XhLYkRUx9cP7Jkv5vlF8VQFfIFfujsi30ygXmJS1Y=;
	h=To:Subject:Date:In-Reply-To:References:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=xAh8iSxhtp9zGgC2W0Chr0KDKipC686aCQFtY4n5aHI7GeHMTXnx2tcKkTnbVvLcy
	 LY+qP0iolBSVHtvYolCwdPzfzNfCBL+hejQFkVKij90G9Djbc5SfghbSj/nEy3bOgq
	 1TtlRLpvV11tTDTiwJdh+tI+8VSvACna++rGcZAbB1ROiwiBRITmbvHQxlhD85noll
	 B/66cQU1k0DP7NfZ7YM01NtNFGKdzFqCWDpZg42M1gMVd/5cahG+/NpptyCjii9GhY
	 89rDwKej0iCzjMQQKKXP1v+kOF2Sd95XUH+tQSerofYjx6OL9qRGtvD90elp9Y98qP
	 0XqwIf8S0jirw==
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 3E58545495
	for <op-tee@lists.trustedfirmware.org>; Fri, 11 Dec 2026 10:42:20 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NzbQXVjA;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F37B4618E3;
	Fri, 11 Dec 2026 10:42:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 473861F0092B;
	Fri, 11 Dec 2026 10:42:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985739;
	bh=OU93yZKAGxgC0GO3BVtOmuZ2AFZBiSDqBJwOOYg2wlM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NzbQXVjAZDdYX7Az1Nle9/swgsv8KbTItnsvJIUjwQrH4HYrNqkTVfHObkwCUg4yn
	 5mliZxzBM4bTBncfvLA2JZBFFPzW+cauWCilK7TJQ1DWDNq+Og/uH2Ezw11xl4SlSf
	 k5qNl7vW/90zJErodrKK8o97Vi95RCxreML+3Q6L9nKsQqpDdtxXf4nO7ltopYLU0r
	 vQQRTasXbglJJ6Z9HZeBdGteVGBihH9UNhk2/UjcJSvT6KBzbAhIVdIku7W9EO+cFx
	 0Pa5s/GopNiYi8U/Lb9KdpxzAZomIhKjoU1/unmxGwrJ7oiDnHHDdAHeyiRDh3tOE1
	 fbYTrn7Q8MoGw==
To: lee@kernel.org,
	Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
	Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	op-tee@lists.trustedfirmware.org
Subject: [PATCH 02/10] tee: qcomtee: Release input objects rather than input buffers on error
Date: Fri, 11 Dec 2026 10:40:31 +0000
Message-ID: <20261211104200.3403178-3-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211104200.3403178-1-lee@kernel.org>
References: <20261211104200.3403178-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-6.20 / 15.00];
	BAYES_HAM(-3.00)[100.00%];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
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
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ASN(0.00)[asn:63949, ipnet:172.105.0.0/19, country:SG];
	ARC_NA(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[kernel.org:dkim];
	RCPT_COUNT_SEVEN(0.00)[8];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	DKIM_TRACE(0.00)[kernel.org:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 3E58545495
X-Spamd-Bar: ------
Message-ID-Hash: KGV2DCXTHX5S65H2L246SGEZ7UVHPWTG
X-Message-ID-Hash: KGV2DCXTHX5S65H2L246SGEZ7UVHPWTG
X-MailFrom: lee@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/KGV2DCXTHX5S65H2L246SGEZ7UVHPWTG/>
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
Signed-off-by: Lee Jones <lee@kernel.org>
---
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
2.56.1.987.g2ec0ab4260-goog

