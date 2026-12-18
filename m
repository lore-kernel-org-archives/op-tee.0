Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C19D8606A334
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 07:50:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=oImZBDGv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ohb7sOuJ
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 216CD5038F
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 07:50:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1797580255;
	bh=gljB9pxC3sAzvYTV2zNDVPKJXrghiVYMDoP+s5Uh/10=;
	h=Subject:To:In-Reply-To:References:Date:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=oImZBDGvMbqeTLoLhEExQKcqKsiVu5p4cVkuyY7jGK4DUY6jo/lxhyRkKv9QmXYgq
	 xzV+P/tMr+06paO0yjHkup/tZiXFyVI/55leNQEGXUGY5Vb7SSwRh6Ocvucrys8/xr
	 XZ8TmKz9K0b/vVTfdmn9hylhmhkW0HBxhdZXgmdmMwuvolEDj7l5X9AgoHaoTSSTmc
	 yW6/T2o2Km0XVxbbd3G4HI+kxK/LwoFsERnDpuO+KGkndF/FWLAiuBGJmQbARLXNB9
	 uxy6oOgl8jDyapjsJFlKOyO9w8u07nmx2zm0FfIsvJk/K5NeXH3MyxM0PItsxSPdYF
	 vrS4ULPacDsxw==
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 52BFD4388E
	for <op-tee@lists.trustedfirmware.org>; Fri, 18 Dec 2026 07:50:50 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ohb7sOuJ;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8D13643772;
	Fri, 18 Dec 2026 07:50:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 380331F000DA;
	Fri, 18 Dec 2026 07:50:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797580249;
	bh=QdhWaZVuoxhkXMlmQHBZ6eLJso5GjWRfTd2xxcCK9Tw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Ohb7sOuJEjQBop09OFBxf5WISUEb523o0Xe2R3pmBl2tXHs6LI18kb0Zurc/Y4uPA
	 HCRyBrN8jqGGnEUcnjXkYF7zyc+wFzV1ahBDcy7/UFBBCyuZeTyRH6wP1TreoEydKe
	 bpNyWgbt4QkrSFvdO8uRnCkYpPvt6NizUAuNw4k5+44jq/i4vVOfz0nL3ARs4wa9P0
	 mlrYpGPizWGFSVqPm5BDc9IJfgTmMRz29Z16W8Vakwj+4Gj2OurlMXwyoS+S54hKUl
	 RExu5L97YQMf1JvYsSbBqs4RPitksP44TkQActdaIlEsPIRf0lUxNlbZc/yQA1gAzl
	 lKzM8W0UtmwSQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2] tee: shm: don't warn on oversized request in
 tee_dyn_shm_alloc_helper()
To: Georgiy Osokin <g.osokin@auroraos.dev>
In-Reply-To: <20261026150345.284404-1-g.osokin@auroraos.dev>
References: <20261026150345.284404-1-g.osokin@auroraos.dev>
Date: Fri, 18 Dec 2026 13:20:43 +0530
Message-Id: <179758024384.13118.14309209785173048720.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=774; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=gljB9pxC3sAzvYTV2zNDVPKJXrghiVYMDoP+s5Uh/10=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVnl6L6f/X/V13Rlxg+bFFzB58MuKJX/k2yl+/4Pn4m
 k3VN9kZHaUsDGJcDLJiiiypX79N2yb0rzbU6gQPzBxWJpAhDFycAjCRPm5Ghu/x2k+sv3z23LGw
 3sE24mG6jtKWyw+frPk1c9YB96hXexUY/qfk21YfNjS+qPxY1e1r/OyNf57ce/vy4uul7lPPNnR
 cvsQIAA==
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-7.50 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_LOW(-1.00)[kernel.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	MID_RHS_NOT_FQDN(0.50)[];
	R_SPF_ALLOW(-0.20)[+ip4:172.234.252.31:c];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_IN_DNSWL_NONE(0.00)[172.234.252.31:from];
	TO_DN_SOME(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ASN(0.00)[asn:63949, ipnet:172.234.224.0/19, country:SG];
	ARC_NA(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[7];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DKIM_TRACE(0.00)[kernel.org:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 52BFD4388E
X-Spamd-Bar: -------
Message-ID-Hash: 6OX6SV5EF75RDSESKUMVJRRBFXXR7E5H
X-Message-ID-Hash: 6OX6SV5EF75RDSESKUMVJRRBFXXR7E5H
X-MailFrom: sumit.garg@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, lvc-project@linuxtesting.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/6OX6SV5EF75RDSESKUMVJRRBFXXR7E5H/>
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

> tee_dyn_shm_alloc_helper() passes the size from TEE_IOC_SHM_ALLOC to
> alloc_pages_exact(), which needs one physically contiguous block. A size
> above 4 MiB (MAX_PAGE_ORDER with 4 KiB pages) is more than the page
> allocator can serve, so it trips its order warning; on a panic_on_warn
> kernel that is a panic.
> 
> The size comes from userspace and the request fails with -ENOMEM anyway,
> so pass __GFP_NOWARN.
> 
> Fixes: abd135ba215c ("tee: optee: add optee-specific shared pool implementation")
> Cc: stable@vger.kernel.org
> Cc: lvc-project@linuxtesting.org
> Signed-off-by: Georgiy Osokin <g.osokin@auroraos.dev>

Yeah, feel free to add:

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
