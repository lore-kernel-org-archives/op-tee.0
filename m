Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE4F4606A31F
	for <op-tee@archiver.kernel.org>; Tue, 29 Dec 2026 09:04:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pQ9I8pRR
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 2150A5038A
	for <op-tee@archiver.kernel.org>; Tue, 29 Dec 2026 09:04:10 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pQ9I8pRR;
	dkim-atps=neutral
Received: from mail-dl2-f10.google.com (mail-dl2-f10.google.com [74.125.229.138])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 8F8E840AAE
	for <op-tee@lists.trustedfirmware.org>; Sat, 26 Dec 2026 00:08:08 +0000 (UTC)
Received: by mail-dl2-f10.google.com with SMTP id a92af1059eb24-1b56273f6d0so963275c88.1
        for <op-tee@lists.trustedfirmware.org>; Fri, 25 Dec 2026 16:08:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798243687; x=1798848487; darn=lists.trustedfirmware.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=M3gwZq5KHtokE9i4dQmHFY3V7LwX79n1aE9umiuzmLo=;
        b=pQ9I8pRRgUovluqYsE/wfAAAYv2PZ7dzEuGf5P7LxL0WshpENWnRc4SKPSjn6LAZvj
         i2qwT3pCnor4Qy3KLyLUnnzx+FCO498lhVsd7Tm3EGoX4LhHsYifi45arFTQLEzfaJlI
         QjYq4CQKcNFjntQVYY4WAGcGrYpnVaMFHXvi4KbOoQOeoySLHfCJOb/q8zkZ+E0+lceU
         ysqozsksVnx08RDyOuW7nsfMYHAOd7dRQ+zzlz97Rfad2L6/qQYidVdFb1jvWbHCsS3y
         X3TaqQ5p5E5ZNbV79THozqOu0lCuKslDPFr/pJKmvXbQkPLxgoQkFBFEcD6TSKUAqFwe
         QLiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798243687; x=1798848487;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M3gwZq5KHtokE9i4dQmHFY3V7LwX79n1aE9umiuzmLo=;
        b=Y7OVCtaLaFTtD5CYJd4LaSdvFqsN6Msf01FHMJf+CgwohUK2GdRIssnsryPn+gaoxv
         t16oTlVQiBvooOzS36arYYWQ+xswnD27w4ocGM38u9mLMgvezaw+X5Npk+yKi6dhmuw8
         KYIljNRyb+QDFIsXUA2ItvccMNV0mnwl3e8AetwEQRRhs+vvqjzpyCgl+HJBAZ4N8klb
         Rdlu+Q/YdyGIWsCWSXPEfR4q88YhoG8CjyXi0PA7IMw7MLhDCxwlj+m08Oup4UICb91j
         VMrIZqdSEptUCEb6X3bablAxnhgHRY4lSR0j/LbFjCa6mk7rkzNWxPZ4Y5LGKpo80bR3
         sShg==
X-Forwarded-Encrypted: i=1; AL+hErGK1HpIxgzRkQ6/jjliIF2+HNhnQWoGfaXCkEfGd4pfGqMBQ0LyA+n4U4I9Eyl7CWyZpj2KzO4=@lists.trustedfirmware.org
X-Gm-Message-State: AB4q+uENzak/DRzZOnGqbVQ6NH1I5QlTg3b4WXMOGjcJq0o9WBXU8XoA
	8XnLX11W0xyNYZDaFD7nYITap49wM2DzYKfpGbuJcrxwhJ4nlqz41nHY
X-Gm-Gg: AZFdTZePAVJ1fZlJ5h98WQy0vZhvr7GseFI6odzHWKawIcJpTezt5QTeAXBNWyXENO6
	37FQiDAmQNdkNC+DgVEMpsX88LEzHmYlt44uV9tXmY1EfCP0fqa9axJFi7JWm8htMGM5M32v6Vl
	CyjYBKU9aPSYYa0FbiK0wAxXrM6hgCbaJ2REYVF6MhlOpu1qcNLXQC8RdZuBMEYdwfLQcKlQr0K
	HwK6u3VohDaFqiTq67fCqbeOPmaDZ8M8zQm7uJ0JiL3CTE4VmBar2KGCW25zOp4BcBCjGfK4rug
	F65tuJ34RX4y7CBhei8F2KPhwb2ODYqsSF1h1doQ1LqD+duNbA02vmd3h+r/mRKyOhdUFWhk6yh
	lVopOrcJm4lh0Hko6So7ezQt0Oiv2rszeCfBxKPeFbfLoW+XvUisOhd7EjgSrjdU/hvOgvMhsOx
	lY9VaPnV8M8SQMghOpPOD+fcWW0pxHlfHknH4uuvWXoyCcreiGQDcGJrN0hyNLTZV8HidVJkVuo
	2n3bSOPNUmv/oQ98AfAQudmFSkVgPB1T4Wec6s7KWG8gCtoneg78YdveG5YEjkZBsOR5Z8Ajnjr
	94gQH7jXqyQFhC3VqB1RKA4ZAeDg1hGAzcZFbpf3gyhKQgzcXuHpbuIrnCh1eflXu2Sj7YXolat
	PCTd1MF5YrzHe53jvS9bNQDR+V2Zwe3Xj/v16W80NUEMJ+Lr0AntdObdfvykGhxPmD/JcOlryh1
	R2sZ0NmBbM+Y1LS3CJO6s=
X-Received: by 2002:a05:7300:2d07:b0:38d:1577:6877 with SMTP id 5a478bee46e88-38d15778dfamr11847833eec.12.1798243687437;
        Fri, 25 Dec 2026 16:08:07 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm28231361eec.28.2026.12.25.16.08.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:08:07 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
	Jens Wiklander <jenswi@kernel.org>
Subject: [PATCH] tee: qcomtee: user: reject a response to a release request
Date: Sat, 26 Dec 2026 00:07:50 +0000
Message-ID: <20261226000750.58504-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-2.50 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	R_SPF_ALLOW(-0.20)[+ip4:74.125.0.0/16];
	R_DKIM_ALLOW(-0.20)[gmail.com:s=20260707];
	MIME_GOOD(-0.10)[text/plain];
	FREEMAIL_ENVFROM(0.00)[gmail.com];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FREEMAIL_CC(0.00)[kernel.org,vger.kernel.org,lists.trustedfirmware.org,gmail.com];
	TO_DN_SOME(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[gmail.com:+];
	ASN(0.00)[asn:15169, ipnet:74.125.0.0/16, country:US];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	DNSWL_BLOCKED(0.00)[74.125.229.138:from];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	RCPT_COUNT_SEVEN(0.00)[7];
	NEURAL_HAM(-0.00)[-0.991];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RWL_MAILSPIKE_POSSIBLE(0.00)[74.125.229.138:from];
	FROM_HAS_DN(0.00)[]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 8F8E840AAE
X-Spamd-Bar: --
X-MailFrom: dennylin0707@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0
Message-ID-Hash: GI3ITD2R7GJUQJ6JJ6DQB4Y47DICWKT4
X-Message-ID-Hash: GI3ITD2R7GJUQJ6JJ6DQB4Y47DICWKT4
X-Mailman-Approved-At: Tue, 29 Dec 2026 09:00:08 +0000
CC: Sumit Garg <sumit.garg@kernel.org>, linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, dennylin0707@gmail.com
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/GI3ITD2R7GJUQJ6JJ6DQB4Y47DICWKT4/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

qcomtee_user_object_release() queues a request to tell the supplicant that
an object has been released. No one waits for the response, so the
completion in this request is never initialized. However,
qcomtee_user_object_submit() only looks up the request by its ID and then
calls complete() on it. A supplicant that answers a release request with
TEE_IOC_SUPPL_SEND while it is still queued makes complete() use the
uninitialized completion, which crashes the kernel.

To fix this, return -EINVAL for a release request and leave it in the
queue, so that the supplicant can still receive it.

Fixes: d6e290837e50 ("tee: add Qualcomm TEE driver")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 drivers/tee/qcomtee/user_obj.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/tee/qcomtee/user_obj.c b/drivers/tee/qcomtee/user_obj.c
index ff424fc364b5..e5efd8a6afb6 100644
--- a/drivers/tee/qcomtee/user_obj.c
+++ b/drivers/tee/qcomtee/user_obj.c
@@ -671,6 +671,11 @@ int qcomtee_user_object_submit(struct tee_context *ctx,
 	/* See comments for reqs_lock in qcomtee_user_object_select(). */
 	guard(mutex)(&ctxdata->reqs_lock);
 
+	/* RELEASE does not require any response. */
+	ureq = idr_find(&ctxdata->reqs_idr, req_id);
+	if (ureq && ureq->op == QCOMTEE_MSG_OBJECT_OP_RELEASE)
+		return -EINVAL;
+
 	ureq = ureq_dequeue(ctxdata, req_id);
 	if (!ureq)
 		return -EINVAL;
-- 
2.43.0

