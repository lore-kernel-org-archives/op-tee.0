Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41680606A325
	for <op-tee@archiver.kernel.org>; Fri, 11 Dec 2026 10:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=ak9onYm4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FGpJio0N
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 94DCE50373
	for <op-tee@archiver.kernel.org>; Fri, 11 Dec 2026 10:43:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1796985818;
	bh=pfmBh/bJHj0GWict6nkCgjdV03C1Kt32AkIxpoNYmZI=;
	h=To:Subject:Date:In-Reply-To:References:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=ak9onYm4VCYsTiOb5p9tv1mAtqBSR+X/WFPTcak822wRIJ+PdjWRI0VOZWqn2jURl
	 UbThuI8v7yMPNuPMeLxP4AedO22KpwAj+NYawlQdTC3TQzUFrjy8l/ARWQ7rkeUu3p
	 6vtByn0SnpRY+xMkjkO/lgaeYokqxJyMvKf3Iph5goQvUlcUzP7pqt8SgSQbf/YaLQ
	 WcOEuhlKY+ZTAD0nPGzMdnsE4iL4O1qwFnTkYScgLSEWtSD2eilPkHKUq7gW6WTDLA
	 Ggi80Q/dGOZsg+ICXXSAlNITyzhbXK6fnSBfrDEDayG8YqKKp8Hgc4MDzgRY9GIb5W
	 /Q27GTqep044w==
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id BD2C95037B
	for <op-tee@lists.trustedfirmware.org>; Fri, 11 Dec 2026 10:42:27 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FGpJio0N;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1DBC8456D2;
	Fri, 11 Dec 2026 10:42:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 968881F0092B;
	Fri, 11 Dec 2026 10:42:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985747;
	bh=PuCmrXtY0FR9q8BkR05HpASwaSKOkgwtrZydBOj3894=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FGpJio0NuOh0H9mIDKacvQdfWPoCwyQHW1J9gPuG0kHkeabFL4mD6WKjjo78/8Fau
	 Y33149WG+pOol2tkItYX8AWbXiz/ayUDQug4SwY4q0eSUldYhwTFofSyQzEaQParwI
	 7NBgEOmm7x/wCITn2aCbr0HTztEo8DRIAZzp3t8caaVWJaMbCSf0AJH34R+8ZL9KJc
	 xdwkkV5xv1+ku4NbAFbDY0gpjosG+gRvOjG+0IWzsGUHQcEQZhsk2uJPv4v2U2rSO6
	 H/yVpRSew6LM2SsB1gEbJvflYVgI/cG5hBhenytKqEzCl3ZCnAvLpsbl07EUtLh1pd
	 NoGIEnJuAWXEQ==
To: lee@kernel.org,
	Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
	Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	op-tee@lists.trustedfirmware.org
Subject: [PATCH 03/10] tee: qcomtee: Validate QTEE message buffer offsets and sizes
Date: Fri, 11 Dec 2026 10:40:32 +0000
Message-ID: <20261211104200.3403178-4-lee@kernel.org>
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
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ASN(0.00)[asn:63949, ipnet:172.234.224.0/19, country:SG];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[kernel.org:dkim];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[8];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	DKIM_TRACE(0.00)[kernel.org:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: BD2C95037B
X-Spamd-Bar: -----
Message-ID-Hash: GRN6D6HUKN4K6UWDELUVRFZ4KTYVU3WA
X-Message-ID-Hash: GRN6D6HUKN4K6UWDELUVRFZ4KTYVU3WA
X-MailFrom: lee@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/GRN6D6HUKN4K6UWDELUVRFZ4KTYVU3WA/>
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

qcomtee_update_args() copies output buffers using the offset and size
returned in the QTEE message without checking that the size fits in the
caller's destination buffer or that offset + size stays within
oic->in_msg.size.  Similarly, qcomtee_prepare_args() parses callback
arguments from oic->out_msg without validating the total argument count
or checking that each buffer's offset + size fits within
oic->out_msg.size.

Validate buffer sizes, offsets (using check_add_overflow()), and
callback argument counts against the backing message and caller buffer
bounds.

Fixes: d6e290837e50 ("tee: add Qualcomm TEE driver")
Closes: https://sashiko.dev/#/bug/linux-d85a2dc7-1b6f-419e-9487-a52f763aeb3f
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/tee/qcomtee/core.c | 54 ++++++++++++++++++++++++++++++++------
 1 file changed, 46 insertions(+), 8 deletions(-)

diff --git a/drivers/tee/qcomtee/core.c b/drivers/tee/qcomtee/core.c
index 2f85fbaad4f6..8567d2954a31 100644
--- a/drivers/tee/qcomtee/core.c
+++ b/drivers/tee/qcomtee/core.c
@@ -495,11 +495,23 @@ static int qcomtee_update_args(struct qcomtee_arg *u,
 
 	ob = ib;
 	qcomtee_arg_for_each_output_buffer(i, u) {
+		size_t offset = msg->args[ob].b.offset;
+		size_t size = msg->args[ob].b.size;
+		size_t end;
 		void *msgptr; /* Address of buffer payload: */
+
+		if (size > u[i].b.size ||
+		    check_add_overflow(offset, size, &end) ||
+		    end > oic->in_msg.size) {
+			ret = -EINVAL;
+			ob++;
+			continue;
+		}
+
 		/* QTEE can override the size to a smaller value. */
-		u[i].b.size = msg->args[ob].b.size;
+		u[i].b.size = size;
 
-		msgptr = qcomtee_msg_offset_to_ptr(msg, msg->args[ob].b.offset);
+		msgptr = qcomtee_msg_offset_to_ptr(msg, offset);
 		/* Userspace client or kernel client!? */
 		if (!(u[i].flags & QCOMTEE_ARG_FLAGS_UADDR))
 			memcpy(u[i].b.addr, msgptr, u[i].b.size);
@@ -545,17 +557,43 @@ static int qcomtee_prepare_args(struct qcomtee_object_invoke_ctx *oic)
 	/* Use the output message buffer in 'oic'. */
 	msg = oic->out_msg.addr;
 
+	if (qcomtee_msg_args(msg) > QCOMTEE_ARGS_MAX ||
+	    struct_size(msg, args, qcomtee_msg_args(msg)) > oic->out_msg.size) {
+		oic->u[0].type = QCOMTEE_ARG_TYPE_INV;
+		return -EINVAL;
+	}
+
 	qcomtee_msg_for_each_input_buffer(i, msg) {
-		oic->u[i].b.addr =
-			qcomtee_msg_offset_to_ptr(msg, msg->args[i].b.offset);
-		oic->u[i].b.size = msg->args[i].b.size;
+		size_t offset = msg->args[i].b.offset;
+		size_t size = msg->args[i].b.size;
+		size_t end;
+
+		if (check_add_overflow(offset, size, &end) ||
+		    end > oic->out_msg.size) {
+			oic->u[i].b.addr = NULL;
+			oic->u[i].b.size = 0;
+			ret = -EINVAL;
+		} else {
+			oic->u[i].b.addr = qcomtee_msg_offset_to_ptr(msg, offset);
+			oic->u[i].b.size = size;
+		}
 		oic->u[i].type = QCOMTEE_ARG_TYPE_IB;
 	}
 
 	qcomtee_msg_for_each_output_buffer(i, msg) {
-		oic->u[i].b.addr =
-			qcomtee_msg_offset_to_ptr(msg, msg->args[i].b.offset);
-		oic->u[i].b.size = msg->args[i].b.size;
+		size_t offset = msg->args[i].b.offset;
+		size_t size = msg->args[i].b.size;
+		size_t end;
+
+		if (check_add_overflow(offset, size, &end) ||
+		    end > oic->out_msg.size) {
+			oic->u[i].b.addr = NULL;
+			oic->u[i].b.size = 0;
+			ret = -EINVAL;
+		} else {
+			oic->u[i].b.addr = qcomtee_msg_offset_to_ptr(msg, offset);
+			oic->u[i].b.size = size;
+		}
 		oic->u[i].type = QCOMTEE_ARG_TYPE_OB;
 	}
 
-- 
2.56.1.987.g2ec0ab4260-goog

