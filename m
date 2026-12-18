Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DEAE606A32D
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 10:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=rlp0W2XW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oLQupKzT
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id E95065037D
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 10:10:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1797588604;
	bh=y/6ycz6AttkAjyjTIltRQLHeZ2Q97w1FFMZmkmg3QVg=;
	h=Subject:To:In-Reply-To:References:Date:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=rlp0W2XWQzyA+SQJkQFoZGNwOcyiOqnZO3FtbONgfZvyjnP0eTcAdjZHGMzkJvobp
	 YI+dyhTFaphJj0Xt/t3S4Dc5mWG1+0Uj98MnO16K/RFst9pJaSXrW6E6W74cjJ1XPr
	 rP+YBVINDP/5QOIqOeQ+5PLV071uyMe58uz+sAA0P95FBbjNI7vGvSoQB2qtt5quER
	 D2YhRtI2h+7IOMVdm3OgO00o8fJ0ZE7lSBIfxHARcSJES8gIMvPXoJzopD6Tud1o9M
	 3D7Wq/DoOPANmeWtGWjdfSTljGo0/TVTplfXwB5zF2dyBXk6gotNMT7w4dQHr/f/m0
	 xnpxQng47RaAA==
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 82C504388E
	for <op-tee@lists.trustedfirmware.org>; Fri, 18 Dec 2026 10:08:14 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oLQupKzT;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D3D1D40495;
	Fri, 18 Dec 2026 10:08:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A26E1F000D9;
	Fri, 18 Dec 2026 10:08:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797588493;
	bh=AzOOg6/xXK+hczK3OoxWgmTme1FqV+DIxwuqCIwapqM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=oLQupKzTfS3Ce1wewmTVZ9nbz5U2IKXXUbIj2xnGFjiwn6s1a8hIpMUDcGohR+OZO
	 VVMvoDvzBY0CClkt6DMdw65GQyyOm5UWOom/bc6Tkupejd+dT8k3BXO9E7ZNiBsTEe
	 0Ay57Be9TyCmwjK05+/RqGDO69ZNZBLFan1hkQUgY29EbeS3gbZdW1LemUB2GER00S
	 35m9Q/L7pnybdaYdkBC9QSPvKsfPOS1fembm0TyDZ/4h8gn1BELYiv5WmEdJ31tXLS
	 IDf7nd1QXvnMXqYfz7FWi5aGsqkBr6pWVGD+NuXRWFWULOMlWBkPDLOlPbghhOzXey
	 MB+gL7LEuhNRQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 05/10] tee: qcomtee: Release callback input object
 references on early invoke validation errors
To: Lee Jones <lee@kernel.org>
In-Reply-To: <20261211104200.3403178-6-lee@kernel.org>
References: <20261211104200.3403178-1-lee@kernel.org>
 <20261211104200.3403178-6-lee@kernel.org>
Date: Fri, 18 Dec 2026 15:37:47 +0530
Message-Id: <179758846735.13118.13565634679525132935.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=771; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=y/6ycz6AttkAjyjTIltRQLHeZ2Q97w1FFMZmkmg3QVg=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVWf+86Hqdut1ri3Krmea+PX99C1Xqd188X+hWtEMpc
 gqnRZRpRykLgxgXg6yYIkvq12/Ttgn9qw21OsEDM4eVCWQIAxenAExEbyfDH95JJmflCqK4i598
 F/9xjumA6a0njy5qHu14Eak2UUhN5Swjw0ODawG6/mElnx92ml7dP20O4/+Vi3w09r7QXrDrd4r
 EcR4A
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-7.45 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	BAYES_HAM(-2.95)[99.79%];
	DWL_DNSWL_LOW(-1.00)[kernel.org:dkim];
	MID_RHS_NOT_FQDN(0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	R_SPF_ALLOW(-0.20)[+ip4:172.234.252.31:c];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	MIME_GOOD(-0.10)[text/plain];
	TO_DN_SOME(0.00)[];
	ASN(0.00)[asn:63949, ipnet:172.234.224.0/19, country:SG];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_TLS_LAST(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[8];
	RCVD_COUNT_TWO(0.00)[2];
	DNSWL_BLOCKED(0.00)[172.234.252.31:from];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	DKIM_TRACE(0.00)[kernel.org:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 82C504388E
X-Spamd-Bar: -------
Message-ID-Hash: OLVUS4C6Z6MUBNUVZMEQLW5AOUTVN7SD
X-Message-ID-Hash: OLVUS4C6Z6MUBNUVZMEQLW5AOUTVN7SD
X-MailFrom: sumit.garg@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>, Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/OLVUS4C6Z6MUBNUVZMEQLW5AOUTVN7SD/>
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

> Callers such as qcomtee_object_invoke() transfer ownership of QTEE
> input object references in u to qcomtee_object_do_invoke(), relying on
> it to release them via qcomtee_qtee_objects_put().  The three early
> -EINVAL checks in qcomtee_object_do_invoke() return without calling
> qcomtee_qtee_objects_put(u), leaking those references.
> 
> Call qcomtee_qtee_objects_put(u) on the early validation error paths
> before returning -EINVAL.
> 
> Fixes: d6e290837e50 ("tee: add Qualcomm TEE driver")
> Closes: https://sashiko.dev/#/bug/linux-37b1a606-d2f0-411f-bc35-04267b8f4624
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Acked-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
