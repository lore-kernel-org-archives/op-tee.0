Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C506606A32D
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 10:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=1xVRsW7v;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NynPRTZi
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 5B21C4553B
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 10:12:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1797588751;
	bh=xAEwx4vVSOcOPh6di8P/wJUqFZXoqxMauhNUhOxEJdQ=;
	h=Subject:To:In-Reply-To:References:Date:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=1xVRsW7vxU5kcc/rMGMPo75LzOtghNX/mEjeN/bCMgImAoc3ucmbuGottACL3CVrv
	 AcsEZ85+qUQ0+rTBHcSpIH73fVC6BVFJi9X4RUHNSOv6c2XhJkiqnzh7vVbYdn/6K4
	 clpz27ol9s3fJv2eIZOwVTrwM9henFMhkJnDXbF9DVJBm54g5JYJ7b7o87U2qBpimu
	 QY5gi4bMx1tpm2Ks9Tm6xBBduTvxTvkLkV+XWNNEIX9v7JD4e14HuBaPzX5DxVrxA0
	 Pt53cI0XqYKSCnhbfzRuLSXO0OULsNuOaoQ8TFkSTgxFyB+9ygL0rAeP0zRubWoUNO
	 tnDMIq/3nN0OQ==
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id B18025038F
	for <op-tee@lists.trustedfirmware.org>; Fri, 18 Dec 2026 10:08:28 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NynPRTZi;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 795376254C
	for <op-tee@lists.trustedfirmware.org>; Fri, 18 Dec 2026 10:08:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 058271F000DB;
	Fri, 18 Dec 2026 10:08:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797588508;
	bh=zC0Go8pwZozak1vvhHiyYgkxWIDnjuxe5UcbXQW1t6Y=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=NynPRTZivjPuDNaURoCm64uMq8e4gylyaCStsLH0rjgy0vPUnk1HvGne0T5RC1vVU
	 DJ7NoWmksGwmpMP14R0eJd27+lsb8h+kv7JraypY/BOWKpUa73qX7k1BjE4WVB821b
	 pwQqfmf8YoGYsnbrPLxM2WQXmszPWhUxVy7ZbxkrFyr3ew4eGsDwIhRPBaQD0H3pBC
	 7jzA3fOe0v5Q8KJEwyjsxAbxWe+kfITBB6zB3WbEpE33clSTIFIc9zuwwFmPSarbiu
	 JaXjlCBhD5/TLvorKqT94WNzEy/N9AX1gycJFSoXuuhjgehoYsQee8GrhzaCcK2273
	 DYKrB1cSU2zTw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 10/10] tee: optee: Check tee_shm_get_va() errors in
 handle_rpc_func_rpmb_frames()
To: Lee Jones <lee@kernel.org>
In-Reply-To: <20261211104200.3403178-11-lee@kernel.org>
References: <20261211104200.3403178-1-lee@kernel.org>
 <20261211104200.3403178-11-lee@kernel.org>
Date: Fri, 18 Dec 2026 15:37:47 +0530
Message-Id: <179758846735.13118.17313476777215895741.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1875; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=xAEwx4vVSOcOPh6di8P/wJUqFZXoqxMauhNUhOxEJdQ=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVWf8pX64skFws66Ch+iUsJafSTDsp56jCTqH6Pw6Bp
 ufs9ld3lLIwiHExyIopsqR+/TZtm9C/2lCrEzwwc1iZQIYwcHEKwERufmD4XxrmEzr/XcRuxT0H
 O+MkQ1p+miVKtVQ9Ovd/6qE9V8qqnjAyNJgb6ioY3UzY4eIS9nzjS8afF+VTFqgkM1g92PzFYt8
 1NgA=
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
	TO_DN_SOME(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ASN(0.00)[asn:63949, ipnet:172.105.0.0/19, country:SG];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[7];
	RCVD_TLS_LAST(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_COUNT_TWO(0.00)[2];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	DKIM_TRACE(0.00)[kernel.org:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: B18025038F
X-Spamd-Bar: -------
Message-ID-Hash: FE62S4ZPZUXISU7Q2IXLF5BBEPI6AVOH
X-Message-ID-Hash: FE62S4ZPZUXISU7Q2IXLF5BBEPI6AVOH
X-MailFrom: sumit.garg@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, Ulf Hansson <ulfh@kernel.org>, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/FE62S4ZPZUXISU7Q2IXLF5BBEPI6AVOH/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Sumit Garg via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Sumit Garg <sumit.garg@kernel.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> handle_rpc_func_rpmb_frames() passes the pointers returned by
> tee_shm_get_va() directly to rpmb_route_frames() without checking
> IS_ERR().  If an RPC parameter carries an invalid shared memory offset
> or NULL shm, an error pointer is dereferenced.
> 
> Check IS_ERR(p0) and IS_ERR(p1) and return TEEC_ERROR_BAD_PARAMETERS,
> matching handle_rpc_func_rpmb_probe_next().
> 
> Fixes: f0c8431568ee ("optee: probe RPMB device using RPMB subsystem")
> Closes: https://sashiko.dev/#/bug/linux-29ab5659-1ca8-483f-b1fc-1515c3e50068
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
>
> diff --git a/drivers/tee/optee/rpc.c b/drivers/tee/optee/rpc.c
> index b0ed4cb49452..4e06ac9250bf 100644
> --- a/drivers/tee/optee/rpc.c
> +++ b/drivers/tee/optee/rpc.c
> @@ -393,6 +393,10 @@ static void handle_rpc_func_rpmb_frames(struct tee_context *ctx,
>  			    params[0].u.memref.shm_offs);
>  	p1 = tee_shm_get_va(params[1].u.memref.shm,
>  			    params[1].u.memref.shm_offs);
> +	if (IS_ERR(p0) || IS_ERR(p1)) {
> +		arg->ret = TEEC_ERROR_BAD_PARAMETERS;
> +		goto out;
> +	}
>  	if (rpmb_route_frames(rdev, p0, params[0].u.memref.size, p1,
>  			      params[1].u.memref.size)) {
>  		arg->ret = TEEC_ERROR_BAD_PARAMETERS;
> diff --git a/drivers/tee/tee_shm.c b/drivers/tee/tee_shm.c
> index 0ed23fdbc39f..9ae7670a3c48 100644
> --- a/drivers/tee/tee_shm.c
> +++ b/drivers/tee/tee_shm.c
> @@ -639,7 +639,7 @@ EXPORT_SYMBOL_GPL(tee_shm_free);
>   */
>  void *tee_shm_get_va(struct tee_shm *shm, size_t offs)
>  {
> -	if (!shm->kaddr)

This is a TEE core change which isn't covered in the commit message. It
also fixes the NULL shm dereference in handle_rpc_func_rpmb_probe_next()
and other tee_shm_get_va() callers, so I would rather split it out as a
separate fix.

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
