Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC02160A2602
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 13:40:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=17t+75Qp;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=j3rsssV9
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 4CF1650389
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 13:40:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1797601218;
	bh=/gn7FD0e9XE7X+rkqn5WdvSca2fMLnptxHNbYzwnerg=;
	h=To:Subject:Date:In-Reply-To:References:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=17t+75QpjA8wetF3xSZSkud2p+xKtfGtG/gvZ2Z2FVCHrNCXHAHu/lc/OyAfs9nBe
	 9+hF6/fHDwVyQIvzkMxCG0E1LNZPxO/aSjRxLfEQUwYNWwm9d0JiVJeYGAzBxVOCiS
	 8I1cdt+sTSE6l/BBJSZNYCp4zUlBkmTYHU8XrLBHCnBz774NrMNiV+eGpcH32IeiRH
	 Qr+QxHOremZAyy7D2g6QPDspv21pmQfr6nLQJDOs+uzw/2TvUfu+4F1YZRI0R/qucJ
	 8ZPGBNcSOTZ0t6FbRRHZ0IID/aeTq+o5IyT9baTgtSoiY0uXI1Q/BLV1+omUExpwT+
	 YHhGrNspMdoSg==
Received: from out162-62-57-210.mail.qq.com (out162-62-57-210.mail.qq.com [162.62.57.210])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 8B59244EF9
	for <op-tee@lists.trustedfirmware.org>; Fri, 18 Dec 2026 11:50:58 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (1024-bit key; unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=j3rsssV9;
	dkim-atps=neutral
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797594655; bh=T3Mc8iae3qurSKMwjobpWxcmk1MarQlYJ1UU8QRvUYs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j3rsssV9nRUKsrbdE7xYROCqpRR4vYDvHflIRMNwZgl/GBq53A4hB77DyPlUS2379
	 8AD0HH5ttGLtPmP3pONsazi3R5nvTYCx3ELv1LMCjeVveXD/Q7HV3LqAWItNZFxvu5
	 oWnydcU9o4Jmdo7SlByEmQDGVdKQSwtpKBMRnEKo=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id CA19BE8E; Fri, 18 Dec 2026 19:50:33 +0800
X-QQ-mid: xmsmtpt1797594633tvrkljb15
Message-ID: <tencent_4185ECE0DFD0085A8C4F8FDDF574A32B5009@qq.com>
X-QQ-XMAILINFO: Oc2e0q0Op0JgmoCVPKpVule0XYsXkzFvVhWXbXHuSBloi0uzUi5FcJ30fGIg2j
	 tlFjdQmgT4CeYs8KT0AF3CjMXIkKit9ypgrMSWu2tzNO2bZXJc8YCDDKdHeXs/ktN3Zr17TzhDml
	 pOTojURH8NjeF1cOQp7mNqHn7H7p5s+gF8ZZhvrZfREgvTn4zmK5Kaggr7prR4n9n2JyM+x1tTAS
	 GD2blfVkcY4v6OnWC1lFCcsFkhmRMXURCkI5ICJa1P7TRaeXKSTBbNlGyg8SVNnbtTlkvghYcPtg
	 Dg5nRxRaXroe81RNip0YHKDGiWNn1j8B+ZOf2H7/Sc2n34OURu0S18P7fXGOey8Rv67E/lFlnX8G
	 FfAwLt1nGon003YBdWPMSkotTqZ0QFgA4dUSr1pPTQ7VjhZ4lF+CJsl8B8gVWQkxsz6Qx8BhbTa3
	 LK4t65nvYvmw1OiW58O48aVbZ2rUEOQfkrBWLfd7eQKOvjgqERkW1DH+IdzXzKn2se5JpQa0g+hZ
	 MKifxYLjnVdh/ybtpoJFZkj6azX2i6PVVSMcHl0Ch1k/68WfjhZnVnVqxBxzBq0PVK7kn+8qMGVC
	 m1BQxFv3F6zCB45ZxMNzvyeEkAVRSkMLxa3ys1xYcKLoef9iZ3b/PVGF99G6fkdYEl7G4LZTw6eu
	 ukDqVcxp85JkCh4ZsiEUdaLeTtaFz/dzA1gHMYWMgU/8Ebq3AYKrUGVuQ/adCz3U4XoV4GaCPw6b
	 nh8Y8kKWOeaFotupdD9hlropbKz5O7lU44iyFCuv3BpOZc6u5TqF4cmeqWM73ZRZAOR0RqBJzfM7
	 xufvHrpSdMTgHvzbYulhaen36l0dF4jDbZZYzZKrn+XfkT7iMR973Pb8aWAk+Oj6w9i1RILyPdqi
	 4G2lE+FO90qus+MZHnj5IZy/tNko0UsvJp/rt7fzpOTU+a4eVFLO+Z6hj7STJqMJ0bh5UinvhY9j
	 3wlek6LcLRafPC3TfjriEMqs5AQz6JtQMlvlAZUC/r+4JMeMs4dzCM0Oh+xpyoxsSwQgUQOEMLUw
	 cX4GZXBulnmY8QBOIsPiEQxGURvESzOJj5Ntz6CArZNiBETxg2
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
To: Sumit Garg <sumit.garg@kernel.org>
Subject: Re: [PATCH 2/2] optee: avoid phys_addr_t truncation in dynamic protected memory pool
Date: Fri, 18 Dec 2026 19:50:26 +0800
X-OQ-MSGID: <20261218115026.1143-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206113813.9768-3-1045704958@qq.com>
References: <20261206113813.9768-3-1045704958@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-3.50 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	DMARC_POLICY_ALLOW(-0.50)[qq.com,quarantine];
	R_MISSING_CHARSET(0.50)[];
	R_SPF_ALLOW(-0.20)[+ip4:162.62.57.0/24:c];
	R_DKIM_ALLOW(-0.20)[qq.com:s=s201512];
	MIME_GOOD(-0.10)[text/plain];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_ONE(0.00)[1];
	ASN(0.00)[asn:132203, ipnet:162.62.56.0/22, country:CN];
	TO_DN_SOME(0.00)[];
	FREEMAIL_ENVFROM(0.00)[qq.com];
	FREEMAIL_FROM(0.00)[qq.com];
	DWL_DNSWL_NONE(0.00)[qq.com:dkim];
	ARC_NA(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[162.62.57.210:from];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_TLS_LAST(0.00)[];
	DKIM_TRACE(0.00)[qq.com:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 8B59244EF9
X-Spamd-Bar: ---
X-MailFrom: 1045704958@qq.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0
Message-ID-Hash: CEQN74YVYZORMFY42QJQAG7HCE5ARVKY
X-Message-ID-Hash: CEQN74YVYZORMFY42QJQAG7HCE5ARVKY
X-Mailman-Approved-At: Fri, 18 Dec 2026 13:39:46 +0000
CC: Jens Wiklander <jenswi@kernel.org>, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/CEQN74YVYZORMFY42QJQAG7HCE5ARVKY/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Jingyi Sun via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Jingyi Sun <1045704958@qq.com>
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_REPLYTO_END_DIGIT,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sumit,

Thank you for the feedback!

1. Fixes tag: You are completely right that FF-A depends on ARM64 and
   32-bit only became reachable with SMC ABI support. I will update the
   tag to:
   Fixes: dbc2868b7b57 ("optee: smc abi: dynamic protected memory allocation")

2. Platform / lowmem question: To be completely transparent, this was
   found by static code inspection rather than observed on a specific
   production board.

   On 32-bit ARM with CONFIG_ARM_LPAE, "lowmem" refers to the linearly
   mapped window starting at PHYS_OFFSET rather than strictly physical
   addresses below 4 GiB. On platforms where DRAM starts at or above
   4 GiB (for example TI Keystone 2 with KEYSTONE_HIGH_PHYS_START at
   0x800000000 in arch/arm/mach-keystone/keystone.c, or LPAE systems /
   AArch32 guests whose PHYS_OFFSET places lowmem at or across the
   4 GiB boundary), lowmem pages returned by dma_alloc_pages(...,
   GFP_KERNEL) still have page_to_phys(page) >= 4 GiB.

   That said, if no real 32-bit OP-TEE deployment currently runs with
   lowmem >= 4 GiB, I am happy to drop Cc: stable (or follow whichever
   direction you prefer) when sending v2.

Best regards,
Jingyi

