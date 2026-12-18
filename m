Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47AD0606A684
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 10:11:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=Qkxrlj6x;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lfYygy3t
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 9B32150387
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 10:11:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1797588663;
	bh=EbPLdCk4JTW5Qdwij26APc32s43dzsDkMkyzEd+oeM4=;
	h=Subject:To:In-Reply-To:References:Date:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=Qkxrlj6x+RDl+e4pq/myPTUD9UhailhsufcEj6GZSipEMewtr/pxlr9GY2OnyGDmk
	 x6qgmKceK4H4Pxs63WHN76UqYP/xwIVVUytcUh3hszTBwNeScDbf7z8PdIyUqGWACY
	 aAIgVCxKSm9dOaYPoqCgZPtDfw9SI6C9gpJ9BhXcZhWwCu76qGzZCzAP4D22su1Sda
	 IQmbahBi/njNkq4gplC5obFLUBYG1/m/TbY6xpVsn/KN3gvf0nh4oketc8+H6pQFiw
	 4dc2zULeqj/kXMvY4kIs9Zj8nKCZAE3A9JtbS86fWVmeY/YAlxmkKFXsyVCZIyTutv
	 d/eanpyz0uv4w==
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 1B11250384
	for <op-tee@lists.trustedfirmware.org>; Fri, 18 Dec 2026 10:08:20 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lfYygy3t;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D5CB66129A
	for <op-tee@lists.trustedfirmware.org>; Fri, 18 Dec 2026 10:08:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E3AD1F000DC;
	Fri, 18 Dec 2026 10:08:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797588499;
	bh=NS1yz6OGaclUooXXeKXaqC/bzcXOYCUA4eJe8f8yzdY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=lfYygy3tmSXt5UFBfPZPlQVy0N0vgnfL6ElZ0dagfddNYL9rTT2Uez4KroL+EroMe
	 A5TEsOuAGJgMpdZDvrSGbaYrzeLVr0mH5xF+AGYWUCJkO8MlsubqPIowe6XRtA+E/f
	 VLRC6IOk4i7wTKyk0cTalfdsmH7vdWyBxQ0Zv2TgFnYQnf8EjH/7VGZB/YpaTmeciU
	 /IY1ci80qf9LgvJaEBnJpZ6SvOpCgGpbZFCYUPNhd46Yfq3GR/5kqvPEBsBb1R+MxB
	 gElwSzMOnkUGIV+Pczh6zXii3cHR2T/HRciZLb5ISThwMIEKx/EmDtTPjekRTno4it
	 mEd0YQpVATqNQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 07/10] tee: optee: Serialise dynamic protmem pool
 teardown with refcount_dec_and_mutex_lock()
To: Lee Jones <lee@kernel.org>
In-Reply-To: <20261211104200.3403178-8-lee@kernel.org>
References: <20261211104200.3403178-1-lee@kernel.org>
 <20261211104200.3403178-8-lee@kernel.org>
Date: Fri, 18 Dec 2026 15:37:47 +0530
Message-Id: <179758846735.13118.5327935450432446512.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1043; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=EbPLdCk4JTW5Qdwij26APc32s43dzsDkMkyzEd+oeM4=;
 b=kA0DAAoW1BqjeU3rPJwByyZiAGslBf2gNu4kOnOK9MhuYUetBRc+cyprZmEtuLbI/Gmjn7Rqs
 Yh1BAAWCgAdFiEEZfX2lrYS/n1VOsgM1BqjeU3rPJwFAmslBf0ACgkQ1BqjeU3rPJyVZQD7BRFb
 W/Fs6ASAkpGlxaq7kB34hSrxWtetDIUt3wCogjIA/0RjMo8QqgHuDOu2yM/yoONwemNHhD0Z432
 4466y5xQJ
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
X-Rspamd-Queue-Id: 1B11250384
X-Spamd-Bar: -------
Message-ID-Hash: U4D6ZPSP4HK7UVYKREATR7KXDOEVRANB
X-Message-ID-Hash: U4D6ZPSP4HK7UVYKREATR7KXDOEVRANB
X-MailFrom: sumit.garg@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, Kees Cook <kees+treewide@kernel.org>, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/U4D6ZPSP4HK7UVYKREATR7KXDOEVRANB/>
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

> put_dyn_protmem() decrements rp->refcount to zero before acquiring
> rp->mutex.  A concurrent get_dyn_protmem() can fail
> refcount_inc_not_zero(), acquire rp->mutex first, observe a non-NULL
> rp->gen_pool, and call refcount_inc() on a zero refcount while
> put_dyn_protmem() subsequently destroys the pool.  Additionally,
> init_dyn_protmem() publishes rp->refcount without release ordering
> relative to rp->gen_pool initialisation for the lockless fast path.
> 
> Use refcount_dec_and_mutex_lock() in put_dyn_protmem() so the final
> decrement to zero and pool release are atomic under rp->mutex, and
> publish the initial refcount with release semantics in
> init_dyn_protmem().
> 
> Fixes: 2b78d79cdf96 ("optee: FF-A: dynamic protected memory allocation")
> Closes: https://sashiko.dev/#/bug/linux-b5f17a7f-0f8f-4f04-918e-6dac8233df29
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
