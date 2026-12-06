Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1D4C606A322
	for <op-tee@archiver.kernel.org>; Mon,  7 Dec 2026 08:08:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=cS9cZH3P;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=SZxtjN1v
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 364F450372
	for <op-tee@archiver.kernel.org>; Mon,  7 Dec 2026 08:08:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1796630922;
	bh=0vgG51PtMl/HL0p3oCXfDHm4g6vy4cZDAY6fDXKIFNM=;
	h=To:Subject:Date:CC:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From:Reply-To:From;
	b=cS9cZH3P2X8OaVU4wpT8ARWSMZWKsKayOacM0j/B+MpRKlDwUNtoUFFXeVy32CYTG
	 ITMO5N4b8Bl5OC/2nKX/Mly5iuZQsf4MI7Ef09vxaQ+EqYTJUC2l+Ij/H4d72XPL/H
	 xpgNLfMfSTSYZ3yjzrseQFsNjSLGQTthQXyuKdgz23Zd0s081DkZehMUGJ5Bja+ogh
	 yw44N4xG1lH7rwhUuZbN664wgmUKM4C1hgULUFrPMLIyIz+BXW4iEo5gMF5VCjpVok
	 5IAQIkZdaDa5Ol/8zQJypya2Wkb5ZVTnYSYQMKD8dyZG/dBOS+C6kAKSSx64obtSfC
	 NKwBLVIR+ACxA==
Received: from out203-205-221-192.mail.qq.com (out203-205-221-192.mail.qq.com [203.205.221.192])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id CF2F244F84
	for <op-tee@lists.trustedfirmware.org>; Sun,  6 Dec 2026 11:38:23 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (1024-bit key; unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=SZxtjN1v;
	dkim-atps=neutral
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796557100; bh=9XXp6IxB5gY6bpbM1QdqbO0N7rq78SoC0jVdLE1kO0E=;
	h=From:To:Cc:Subject:Date;
	b=SZxtjN1vPB2m+RD+bdAp4ywqZVyU2xtDSqsx7+FgIT2E2t3iLIIkDa6IfQFwJWwAM
	 VfA5gm5wGUEPcep7MZxxOYKzphSISTjJ2pZ+H3lOhtcBMCBOqqs5/dT3UIU3HCK05c
	 KlLLeKzAG5iBkTOGDx4RiUo8z5Z2XPm55MNc7P7E=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 98F1AECE; Sun, 06 Dec 2026 19:38:15 +0800
X-QQ-mid: xmsmtpt1796557095tzlvc0g4j
Message-ID: <tencent_7DAE54F40875C253A281B7A09D9EB8BFEA0A@qq.com>
X-QQ-XMAILINFO: MllZffuBkEb5tU7izyEjsvKNRVsGB5c6w/KnMw/WrQKgu0hC7KKJjy7eghVobh
	 /TgqHTDONc5nO2nqYL4B8TYBinQB6CxArxsEaOCG29LcL5zPktsxz+JEQIIkZWEFeCWnHQVQet/I
	 4unhG/2jFbFmgXsaIdzBaz1ZYercvbxHYSZnZS92QFYsEsjmXv154j1edwMxcMiY05jv7naUTZt9
	 5Gnd85XL8/uwQ9WKnhlVXyqqn9oroXyTGMj9jzqdVgbGv/4se1XTSNaYb7jjgqCi8caHI7pHNhlc
	 XjUU28wsgiRSOe4adMSNaWiTHmCsX5WG/AVULqWdynBSfisfoKFZoVBeFl/pe/Xy8WYxOrX4RiqX
	 XQUxQYgyq3chS4VBa9g6s47w1NICZVyf3NyiDDuRgA98Ngjl2scP1lzlQ6fwd7ZZRJPQZOfIHA9T
	 /xuAzRpWHMbcrn0NskZb//HvbmGaDHbvXLxS3MKzCd85gGEWk+S6I7ee9i6i/W7ySyyVwXqngzF5
	 kxOkYtyezHnpuSHVdMIJxbkW5+uWeIwCdP8rLBKtsY609Qx9XcTBoUrdbGtkwyu6650rERkQ3sP6
	 pHzaSEs78tVxKDEESmWOiDikQNRkrVZGNbGK30uMaA8Og78R9996faeBoJ4ZoapIMAE6uy0JiI41
	 7k8fqzt0pEFhkoFJDjaQ7HfVuBF1RdU0Otzz2XqlXCgnYuiywXFe1hbyuyVvBHDbNb/zlXWa4pHs
	 edQE3rwypBqDvRCDXy4NnwUCA8Ut0goJtPiy0oAeqBKcrIRuFBFyE1lVZoIaSU/LkDUUJbACHuz9
	 V3VrO2yxk+VKntS0Q2lu9xOArwa1hxQNCJM7AGIvsB4zOz2enHQiVHJcMXBNrgWCgI2Yy7QMnm5U
	 4KnbJgMFS8zQB3G6/i5hcW9vKLzpCv1f4UHgCqL4R3USCNeK9NTJXZc0Cm228WzwWY4esksLtA6p
	 f6alqq4zMj5VJPzcNpghRY6i0AE/Nd49mte6Y/CdQU0BTvNGfPYTqrx+hAXqvLZczCbkgXtmcKjB
	 pe3HqIXm73wjpbSSsJo7hn5x7Jc6x9+hfZ3+mMPAcN7ZcadprfEpZHA6bPdqxbKjX4fqR9Xw==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
To: Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>
Subject: [PATCH 0/2] tee: avoid phys_addr_t truncation in protected memory pools
Date: Sun,  6 Dec 2026 19:38:11 +0800
X-OQ-MSGID: <20261206113813.9768-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-3.50 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	DMARC_POLICY_ALLOW(-0.50)[qq.com,quarantine];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[qq.com:s=s201512];
	R_SPF_ALLOW(-0.20)[+ip4:203.205.221.128/25];
	MIME_GOOD(-0.10)[text/plain];
	ASN(0.00)[asn:132203, ipnet:203.205.220.0/23, country:CN];
	ARC_NA(0.00)[];
	FREEMAIL_FROM(0.00)[qq.com];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_ONE(0.00)[1];
	RCVD_IN_DNSWL_NONE(0.00)[203.205.221.192:from];
	FREEMAIL_ENVFROM(0.00)[qq.com];
	MIME_TRACE(0.00)[0:+];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-0.999];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[lists.trustedfirmware.org,vger.kernel.org,qq.com];
	RCPT_COUNT_FIVE(0.00)[5];
	FROM_EQ_ENVFROM(0.00)[];
	DWL_DNSWL_NONE(0.00)[qq.com:dkim];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	DKIM_TRACE(0.00)[qq.com:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: CF2F244F84
X-Spamd-Bar: ---
X-MailFrom: 1045704958@qq.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0
Message-ID-Hash: L6FK2SU2MUMYQHYKC6VKCGRTTCSDJPJA
X-Message-ID-Hash: L6FK2SU2MUMYQHYKC6VKCGRTTCSDJPJA
X-Mailman-Approved-At: Mon, 07 Dec 2026 08:04:10 +0000
CC: op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, Jingyi Sun <1045704958@qq.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/L6FK2SU2MUMYQHYKC6VKCGRTTCSDJPJA/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Jingyi Sun via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Jingyi Sun <1045704958@qq.com>
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_REPLYTO_END_DIGIT,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Both the static protected memory pool in drivers/tee/tee_heap.c and the
dynamic protected memory pool in drivers/tee/optee/protmem.c pass 64-bit
phys_addr_t values directly to gen_pool_add(), gen_pool_alloc(), and
gen_pool_free(). Because gen_pool tracks addresses as unsigned long and
treats 0 as an allocation failure, physical addresses at or above 4 GiB
on 32-bit LPAE kernels silently lose their upper 32 bits, leading to
false -ENOMEM errors, wrong struct page mappings, and offset underflows.

Switch both pools to use gen_pool_add_virt() with PAGE_SIZE as a non-zero
synthetic virtual base and gen_pool_virt_to_phys() on allocation
(matching drivers/tee/tee_shm_pool.c), and validate that the pool size
is non-zero and does not overflow the synthetic range.

Jingyi Sun (2):
  tee: avoid phys_addr_t truncation in static protected memory pool
  optee: avoid phys_addr_t truncation in dynamic protected memory pool

 drivers/tee/optee/protmem.c | 21 +++++++++++++++------
 drivers/tee/tee_heap.c      | 19 ++++++++++++-------
 2 files changed, 27 insertions(+), 13 deletions(-)


base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

