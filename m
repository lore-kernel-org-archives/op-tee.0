Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13BE9606A33D
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 10:11:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=LXDI8ypA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K8M4JE15
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 6C68F5038E
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 10:11:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1797588692;
	bh=p55NIpiNCXIsbkjcqSLxm+xWRze1SOKZakveN2slx8w=;
	h=Subject:To:In-Reply-To:References:Date:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=LXDI8ypAFnmC0RDylqiv04kclEOZTxKMYyU3J7hlhuv3ailtK2Mp5PIYNSYIYvvzG
	 xeLe7VrpQZx5sgphZCNZE+5dnyQSNwAL/Rr9hgszo5AmeyFcNEVnlh+oT8nr9fHVcX
	 eksWDd20nXyBLrlIaT6Ri5C8mMP2INDHvXPS+wN1XKGhEnQIWWjRlescFz5jErP69N
	 DrDljvEX5VuNC9K1NGgM5JN3B0mwt2o3NqcRE+tAYu+29TbWAPmjZpbS9xnwL//oI6
	 zXKsYynOWQazsKFi4N4yx+oX5N6WqMLyUkcWTRObGmys9bGMOPU2gTfeDqQZmzdk9h
	 OsALX8FCCmWoQ==
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id E46B050382
	for <op-tee@lists.trustedfirmware.org>; Fri, 18 Dec 2026 10:08:22 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K8M4JE15;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AB4146252F
	for <op-tee@lists.trustedfirmware.org>; Fri, 18 Dec 2026 10:08:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 542011F000D9;
	Fri, 18 Dec 2026 10:08:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797588502;
	bh=Y5OLww67lCYBCDyaFfZ75FquUN4tCeJmK0pnbh/OI08=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=K8M4JE150a0GRPLta6Jm11UoHuKy7txKLz8zboc3ERbhfXiDqHJ1b6uiqykjzSLB/
	 6iqS35Tq8KPzAJI9KwT0TKT//g/zq8eum5Wxx/bykzz8UUigzi2jpNomIKr4Sj6Zj6
	 0w0K3isTKi6ByBtrmZEGdE0nJNfeQqt5FYkNeVjMvjDsTqYRm45xgTp9bG8QRp3LDD
	 u/REvIZgmoCWRAcSUJSnq5b70kvRYDa0yBSjUABbW52HRb/vvatY03viG3S9vk5zSi
	 5+r2tXP3qh+ni/muwyj8HOmKMXKAhvkWb1KmLGc+LH4w2jfMPbjAAwvSIq6blOCWv2
	 mMhVSCbWvPeGA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 08/10] tee: Reject zero or overflowing page_count in
 tee_shm_alloc_dma_mem()
To: Lee Jones <lee@kernel.org>
In-Reply-To: <20261211104200.3403178-9-lee@kernel.org>
References: <20261211104200.3403178-1-lee@kernel.org>
 <20261211104200.3403178-9-lee@kernel.org>
Date: Fri, 18 Dec 2026 15:37:47 +0530
Message-Id: <179758846735.13118.12610675043408832208.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=857; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=p55NIpiNCXIsbkjcqSLxm+xWRze1SOKZakveN2slx8w=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVWf8Gp+3Uelb4Qevzv70WJx22SLtGHJv2/nOQZChD/
 K+13aevdpSyMIhxMciKKbKkfv02bZvQv9pQqxM8MHNYmUCGMHBxCsBE0osZ/ke6T+ucdm5V2Vdx
 xWdFjw98f7Jq+oRPL7TfqHNZP6r92BHHyLBx0rEJExlafaZE/4zc/5ZX9Y3Cd/m3psd95ljm2+0
 XlWEGAA==
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-7.60 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_LOW(-1.00)[kernel.org:dkim];
	MID_RHS_NOT_FQDN(0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	R_SPF_ALLOW(-0.20)[+ip4:172.105.4.254:c];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_IN_DNSWL_LOW(-0.10)[172.105.4.254:from];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ASN(0.00)[asn:63949, ipnet:172.105.0.0/19, country:SG];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[treewide];
	RCPT_COUNT_SEVEN(0.00)[7];
	ALIAS_RESOLVED(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_COUNT_TWO(0.00)[2];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	DKIM_TRACE(0.00)[kernel.org:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: E46B050382
X-Spamd-Bar: -------
Message-ID-Hash: KREHPR5UT3IRPOLMFUZDMHNJ2DWLXY6K
X-Message-ID-Hash: KREHPR5UT3IRPOLMFUZDMHNJ2DWLXY6K
X-MailFrom: sumit.garg@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, Kees Cook <kees+treewide@kernel.org>, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/KREHPR5UT3IRPOLMFUZDMHNJ2DWLXY6K/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Sumit Garg via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Sumit Garg <sumit.garg@kernel.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> tee_shm_alloc_dma_mem() computes page_count * PAGE_SIZE without
> checking for zero or integer overflow, and
> optee_protmem_alloc_dyn_pool() divides min_size by PAGE_SIZE without
> rejecting values smaller than PAGE_SIZE.  Passing page_count == 0 or an
> overflowing count into dma_alloc_pages() leads to zero-sized or
> truncated DMA allocations.
> 
> Validate page_count with a zero check and check_mul_overflow() in
> tee_shm_alloc_dma_mem(), and reject min_size < PAGE_SIZE in
> optee_protmem_alloc_dyn_pool().
> 
> Fixes: ab09dd6d9201 ("tee: add tee_shm_alloc_dma_mem()")
> Closes: https://sashiko.dev/#/bug/linux-e7005ef2-6d1a-4259-92b8-60d62935fc52
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
