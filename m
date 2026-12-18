Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D2BF606A68B
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 10:09:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=w1NUa+TF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bqGRloPc
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id E17C644FC6
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 10:09:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1797588575;
	bh=z/bt+wj+GUfBeEgXD1hj2MbkukwRmslQKHzmESn7gJA=;
	h=Subject:To:In-Reply-To:References:Date:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=w1NUa+TFbOrphUEXHJ/SACcTx7MgiGCbzOOYU9IVmJHNLGL4YCaVlXllMYqmIgWUP
	 bIafsBjhXalh4nZEze54BaFf0Iipu5Ma+bAYrKG1NFcgosreQXCX0ik7AzvMypuoYD
	 REcQAI7BITcc2FLLD+uZLQz4iBPvNix5/a6mOZbaa+Lv8BxhwCCupFZDxRRUJdbYfe
	 J9m5TEXcEMQzZs6XX8ru4INjjYwMYIISmqcVZ3szITV1unEd2emInV03SDOhY6uEYd
	 BR5SbEmHYd2LZ/kwD2p0lgJwmQ5GH+sh5Oez+6g6mOpWf3bwt46P5Gjr7lyBTaFpN0
	 eUjKfiF68pM1A==
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 2C36144FC6
	for <op-tee@lists.trustedfirmware.org>; Fri, 18 Dec 2026 10:08:11 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bqGRloPc;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E742562448;
	Fri, 18 Dec 2026 10:08:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EB6E1F000D9;
	Fri, 18 Dec 2026 10:08:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797588490;
	bh=/OzYwmuWgPrnxaqeAOPsfuVqzx6dloTg3l6CbDzW6Gw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=bqGRloPcFdwQybOi/h0Z9GXD/I5kgKeAfnZBPUeDgmcL9ks9LlCGppF+YSF3eQSF8
	 +jTjzdvuX0i7erlnuFD5AsWeHMTELSNOb+FGN8Db7p4Ot8JsGwVNY2RrlkX+9XrIb8
	 dnyPCdvZN0snzzyg5FGnCMygCURdzu7D7MIohK8QoEbO/+VXMrMnx8/aX8vjnSK+md
	 9vhKsZ4/WlHSVqpjmsgL97W80ZuvFY6gBdBX/8jh/1YKjshZzVV9uSiiIWmVXGSEer
	 TlwSHBzqLiAjUFsLd9n3pZnjWXc5i3BW+JCLarIcOai9qa/k9aLvWpX+feIllRivfE
	 4djW8haBMbvjg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 04/10] tee: qcomtee: Defer tee_device_register() until
 probe initialisation completes
To: Lee Jones <lee@kernel.org>
In-Reply-To: <20261211104200.3403178-5-lee@kernel.org>
References: <20261211104200.3403178-1-lee@kernel.org>
 <20261211104200.3403178-5-lee@kernel.org>
Date: Fri, 18 Dec 2026 15:37:47 +0530
Message-Id: <179758846735.13118.11528336203569545864.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=754; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=z/bt+wj+GUfBeEgXD1hj2MbkukwRmslQKHzmESn7gJA=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVWf8ss8k7udeDfX/CJZ9PfR1XOGZE7VzfmKki9f7kt
 g6vfK2mjlIWBjEuBlkxRZbUr9+mbRP6VxtqdYIHZg4rE8gQBi5OAZhIzBOGv7KWXru5uTive3y8
 Zm/i+mhO2oenkZue3351tyQpwX/XYR9GhhePZojxyT90tIu/2XVa8Lx+47vdT1fsnZO//W30WcG
 ti5gB
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-7.57 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	BAYES_HAM(-2.97)[99.87%];
	DWL_DNSWL_LOW(-1.00)[kernel.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	MID_RHS_NOT_FQDN(0.50)[];
	R_SPF_ALLOW(-0.20)[+ip4:172.105.4.254:c];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_IN_DNSWL_LOW(-0.10)[172.105.4.254:from];
	TO_DN_SOME(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ASN(0.00)[asn:63949, ipnet:172.105.0.0/19, country:SG];
	ARC_NA(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[8];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DKIM_TRACE(0.00)[kernel.org:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 2C36144FC6
X-Spamd-Bar: -------
Message-ID-Hash: DR2ZPQ2WIML65GKQWF3GGOEY23G6UEBK
X-Message-ID-Hash: DR2ZPQ2WIML65GKQWF3GGOEY23G6UEBK
X-MailFrom: sumit.garg@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>, Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/DR2ZPQ2WIML65GKQWF3GGOEY23G6UEBK/>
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

> qcomtee_probe() registers qcomtee->teedev before allocating
> qcomtee->wq, opening qcomtee->ctx, initialising
> qcomtee->xa_local_objects, and querying the QTEE version.  If user
> space opens the device during that window, ioctls can dereference the
> uninitialised workqueue or xarray.
> 
> Register qcomtee->teedev only after all driver state is initialised,
> and close qcomtee->ctx on the registration error path.
> 
> Fixes: d6e290837e50 ("tee: add Qualcomm TEE driver")
> Closes: https://sashiko.dev/#/bug/linux-3f8363f0-a31c-45d7-93bd-4688fa9eb7f1
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
