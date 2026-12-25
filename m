Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E6D606A31F
	for <op-tee@archiver.kernel.org>; Tue, 29 Dec 2026 09:03:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SE2sp/hU
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 8535150389
	for <op-tee@archiver.kernel.org>; Tue, 29 Dec 2026 09:03:40 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SE2sp/hU;
	dkim-atps=neutral
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 6177144FAA
	for <op-tee@lists.trustedfirmware.org>; Fri, 25 Dec 2026 23:12:45 +0000 (UTC)
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-33e5ae86ff2so867067eec.0
        for <op-tee@lists.trustedfirmware.org>; Fri, 25 Dec 2026 15:12:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798240364; x=1798845164; darn=lists.trustedfirmware.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=913b4U+rVMg7bP6UZ+LyQKp4iDPnLz9lVo1/axJQYdA=;
        b=SE2sp/hUhtCHIyslrTTu/MIdM9knhdtQ6MNwbwXtaSGAJo7fLoycXvs3NeG5dVTtxu
         GSuSjSIVqWm4tKTNMUdVPhFEiAf0Ptsz2bVo2IY+sxBL82OcOJIYUZ/eRoynoPgtqVrV
         ztW+PKggCKCHQZYq8g6JFeavcFfMtJTBhuBbx26ANHIhllI+mnuir4RUKGFoW69oXvgm
         Gu2CCwj6Su2iEdA0dHN5SBUAkoitD4rDl186P3heXnuzfjCGXQVzzq+L1vOqf3WuRTAJ
         ymMPoebvHQFUQ5ZQmgRfSIZhgEl/F451/tdC3/alcoEaujwElP9rA45gGMUx+nV6Gt3o
         HkYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798240364; x=1798845164;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=913b4U+rVMg7bP6UZ+LyQKp4iDPnLz9lVo1/axJQYdA=;
        b=Txofv/Y+lfzUdvMCOci56rLB/FjaFzyx4C2H6zyY1mo8Oyw+JxlVPpNkk6tTS1CrXt
         6PamykEWfpgSKZ+0TBwi1wKJ8mneNoz0iE6DhqRac/G4icZzHg0gI4WG9WYr+d7f40dG
         m906bgQkO8OCe7DJWaHsjcGkDiNVSyCETkr4LYyG4EHGVRjnfnnH7okSlXfvUWEPkJy2
         9xMXkUBhx8uSctN+9sa0mT3+olsIAdm61wqcr8GRQaCAB2NU1X6PncXnttEk3uni1I9w
         6/htc5hHVzEissPP5p/v9ZTZ6o8gfJ1E7fp+XQh/h/JPfJU/NCLnWV4EbocAmfoSDoSO
         42Uw==
X-Forwarded-Encrypted: i=1; AL+hErEIhoOx7S2LuNPRz9Ts2XH9OBME+8GpJHNr34UU2Pue2L+FF5uQpe5yBpNFoF70q8v42bJIN+A=@lists.trustedfirmware.org
X-Gm-Message-State: AB4q+uGGCECU5TguE7sZsSLOs470NQVZK615TWXvfX3JIy1obJ4Na0Os
	ocPhfEHxawyddrDVEyd/6OGKj50T8vcFCAuZj4usHmLxEyJAOuECLoh9
X-Gm-Gg: AZFdTZe4vQk+afsnCuy3nAYynQGccRuCW6Eqi3w8J0FwZ3xW6027s5RMkQghTcTIqnE
	pNaiBGWe4P4e0PL2fLnZPAcsTRcZ2y1vIvuKqvkTXEazcERGQnMZ5LN+KoMuUHMRle7EuoavODz
	XxWBXFXkFjrNJOWWs9DRZGKzDc+kH28wzpxa8o7zKsemvHcHnBzX5f1KeVSqGHY+pQWytrE2v98
	RZy7fd2QSq5DgHCrzUFY7O8L95hf0x/zKXpVs3SnrigYcY+h7S2Vphw8w8fp5eoA6rLjr9HliYU
	9BodVXkIZ2fh+a4mqUOLcJV4kM0CMI4XVEJnkYRcxhiq2Bd6gOHxoFLDbhAJNMQk+GoxIMKttM5
	WdpaOJJXSrUVxdYsEJRULMQzXUfDsje3+uSZ5NdMuaLcNtJx/ZpvDSOpPnlaWkN9liK5cAXQtNr
	2d+EjfZIVNpoDwedepQ0cTh6Rmn//PDWt25I1VsJwSs67CZ/68d7eUJ+8wZDO/xf7purpDju/Yn
	jzI00CInXSlU3dFeGNQnHYfwv/dj6ELMVUwLllIcYtRNM9pkPpDPfEF1SXjIiQzqrWA2C2ipHhk
	2A5qB0XPRf0yomRtkqZlvnW50eJIAV1bGWnbKd3tAytyKzWmUhxHU716etuvFOq6XaqgLBz5a10
	M6oSRhVnG6LPGCDY7PcCjTqjNSNkUaGtnGOY4CpxnNbIIhPC7vprpJ7LG1WR4dKDR77t9kPPPW9
	PV7hsc0YO1ttPqftSAfE0=
X-Received: by 2002:a05:7300:2148:b0:38d:1c2:d945 with SMTP id 5a478bee46e88-38d01c2dae6mr17215086eec.17.1798240364222;
        Fri, 25 Dec 2026 15:12:44 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm28373076eec.23.2026.12.25.15.12.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:12:43 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Balint Dobszay <balint.dobszay@arm.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Jens Wiklander <jenswi@kernel.org>
Subject: [PATCH] tee: tstee: reject an invoke request without parameters
Date: Fri, 25 Dec 2026 23:12:24 +0000
Message-ID: <20261225231224.25818-1-dennylin0707@gmail.com>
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
	FREEMAIL_CC(0.00)[kernel.org,lists.trustedfirmware.org,lists.infradead.org,vger.kernel.org,gmail.com];
	TO_DN_SOME(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[gmail.com:+];
	ASN(0.00)[asn:15169, ipnet:74.125.0.0/16, country:US];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	DNSWL_BLOCKED(0.00)[74.125.229.9:from];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	RCPT_COUNT_SEVEN(0.00)[9];
	NEURAL_HAM(-0.00)[-0.994];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RWL_MAILSPIKE_POSSIBLE(0.00)[74.125.229.9:from];
	FROM_HAS_DN(0.00)[]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 6177144FAA
X-Spamd-Bar: --
X-MailFrom: dennylin0707@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0
Message-ID-Hash: 52243EQXXN54RM3M2XFPVGMP44SQZPVU
X-Message-ID-Hash: 52243EQXXN54RM3M2XFPVGMP44SQZPVU
X-Mailman-Approved-At: Tue, 29 Dec 2026 09:00:08 +0000
CC: Sumit Garg <sumit.garg@kernel.org>, op-tee@lists.trustedfirmware.org, trusted-services@lists.trustedfirmware.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, dennylin0707@gmail.com
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/52243EQXXN54RM3M2XFPVGMP44SQZPVU/>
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

tstee_invoke_func() reads the shared memory ID and the request length
from param[0], but it never checks arg->num_params. When TEE_IOC_INVOKE
is called with num_params set to 0, tee_ioctl_invoke() does not allocate
the parameter array and passes NULL to the driver. If the session is
valid, this leads to a NULL pointer dereference.

To fix this, return -EINVAL when there are no parameters.

Fixes: c835e5a3153c ("tee: tstee: Add Trusted Services TEE driver")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 drivers/tee/tstee/core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/tee/tstee/core.c b/drivers/tee/tstee/core.c
index 79ae5d161638..1415673e7874 100644
--- a/drivers/tee/tstee/core.c
+++ b/drivers/tee/tstee/core.c
@@ -172,6 +172,9 @@ static int tstee_invoke_func(struct tee_context *ctx,
 	u64 handle;
 	u16 opcode;
 
+	if (!arg->num_params)
+		return -EINVAL;
+
 	xa_lock(&ctxdata->sess_list);
 	sess = xa_load(&ctxdata->sess_list, arg->session);
 
-- 
2.43.0

