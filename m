Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB25A606A32D
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 07:32:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=iK0L8Aoy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9Nte0R3
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 38AAF50387
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 07:32:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1797579146;
	bh=gH19FmeVxngmwoIoHzHoWKGd/ClgOyESzKC9JfF8cvA=;
	h=Subject:To:In-Reply-To:References:Date:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=iK0L8AoyrRQ5LIFJksku4SOW/+l2uBEeNtMqKHZzKedaFAc8bSwBwr/9DstHyqf4W
	 cXJlvMG0+ylUZbYsWMx/OFF33Q4u+FVRzH1ji3I6hJ10t+4VlMXpuJ828IYJYvvJLA
	 +oQQBdBCWkS4sCGhk5L16fwGwdUlvlJvrSVXcKbCt7gVhUSIJX4C9Md/cMT+2dHetA
	 K/VUWhJFwF9on4Slv6rS1jS/6hTzJIdfiL4OGiLdwwcxQlt4LtN7WemWzLidTy44Ja
	 M3NlqHFSprVj4E390EUGqgt6vxVlNXSsFn12mtt+cctCOsLUEi/AgBSGMq1KC0oh7k
	 dTwXegG40zZSQ==
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id AF79F44F5D
	for <op-tee@lists.trustedfirmware.org>; Fri, 18 Dec 2026 07:32:21 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9Nte0R3;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 19111600FB;
	Fri, 18 Dec 2026 07:32:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C679D1F000DA;
	Fri, 18 Dec 2026 07:32:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797579140;
	bh=o7wYg31xYwpenbGone7InJcokM4LIDsDYgEOnrqxc5A=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=g9Nte0R3ZrHHgvnizLcQIONBm5QAW7oPXSy8zu2rQQXtA19YhmLCCck147aWhznsU
	 GtkWsUx17e7CuEsZnA83+tiC5ALTox7Hq0oYCZ4qVUevOrHaP1w8ioRzIbAp05a4N2
	 /HJ9lcfJGAz+d6ThxCoDtMUtSGQXDkL5EUTF/kCXcsqJPC4dM04yS6d1g9VGmf8hfq
	 oGaPfOv3iL28xVJMUsXTy8GnoGlSKQcTLfjrqLzafWpaNyNky8ztTbUDinDTsM+5J6
	 ELvAFHMWVEg84+71JZSOcccyeD9oPCZjARwD3wFOeBiMHNOO2HzAX1FvvmtjKgKSBp
	 5XtNMxN+eh2VA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] tee: optee: check for the supplicant under supp->mutex
To: Arun Iyengar <aiyengar1990@gmail.com>
In-Reply-To: <20261120-optee-supp-toctou-v1-1-d9a2bdea1c90@gmail.com>
References: <20261120-optee-supp-toctou-v1-1-d9a2bdea1c90@gmail.com>
Date: Fri, 18 Dec 2026 13:02:10 +0530
Message-Id: <179757913076.13118.9940199540943840895.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=647; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=gH19FmeVxngmwoIoHzHoWKGd/ClgOyESzKC9JfF8cvA=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVHtY+1p5YpDPtocbzrXpX7Y/3q1dvtwi9aJhQf2TW4
 ZjjMw9UdZSyMIhxMciKKbKkfv02bZvQv9pQqxM8MHNYmUCGMHBxCsBEOFUZ/sfE7gt+OOEw60T5
 nL7D/nfOhOobXq64M/WF2NOnIVH5JwIY/rseeF3zesnNeZ7v/q/7526iXH6xvifPPJRr8pY0H92
 L+1kA
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-6.60 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	BAYES_HAM(-3.00)[99.99%];
	MID_RHS_NOT_FQDN(0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	R_SPF_ALLOW(-0.20)[+ip4:172.105.4.254];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_IN_DNSWL_LOW(-0.10)[172.105.4.254:from];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	ASN(0.00)[asn:63949, ipnet:172.105.0.0/19, country:SG];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	NEURAL_HAM(-0.00)[-1.000];
	RCPT_COUNT_FIVE(0.00)[6];
	DWL_DNSWL_BLOCKED(0.00)[kernel.org:dkim];
	DKIM_TRACE(0.00)[kernel.org:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: AF79F44F5D
X-Spamd-Bar: ------
Message-ID-Hash: RNQISGCM7DA5REYSFF2CWPA4FJYKW2VK
X-Message-ID-Hash: RNQISGCM7DA5REYSFF2CWPA4FJYKW2VK
X-MailFrom: sumit.garg@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/RNQISGCM7DA5REYSFF2CWPA4FJYKW2VK/>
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

> optee_supp_thrd_req() checks supp->ctx without supp->mutex. If the
> supplicant is released between the check and queueing, a supp_nowait
> request is queued after optee_supp_release() aborted the queue and
> waits until a new supplicant opens. For in-kernel clients that can
> be forever.
> 
> Do the check under supp->mutex, together with queueing the request.
> 
> Fixes: 42bf4152d8a7 ("tee: add supp_nowait flag in tee_context struct")
> Cc: stable@vger.kernel.org
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
