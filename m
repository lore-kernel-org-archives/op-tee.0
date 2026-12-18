Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF0F606A33A
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 07:47:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=N67lVONM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Om1Qf99w
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 9B37650387
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 07:47:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1797580023;
	bh=kkWtScXUD7WHwgz/ayT2xrqJkZh+YeSUa9mu2jCEMaE=;
	h=Subject:To:In-Reply-To:References:Date:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=N67lVONMaFAYoOu7ItZqS9dKcvwk5fagWFK+R2EcaVtUDxwdoivnt2fPQiLMFGb7k
	 2vrwl9lQ2pGzJNGIPOvLq5MhorLOsp3f2A7OYCjFCEvcYOt3GXi82v0YhxJ2TxW6w8
	 Uw9fhpMh/19hZ0LdAl6AOVvNipACMhTj9FecAxYaCY4/D775UhxdQIsadlHqKiv9Ol
	 5Zz4HaBIYkY6XErtO/zb+qzuttgaIwdOISlwpf5br8U+Ieg983Q1fsYnbecbA4W+5W
	 ti/e9Bkyzm4jBMCHupQ9XHTJ9ByvD142/bGV2jNOs7D7/eEDh2WGoHBCPu6QO1r5V1
	 YpIXnMMfGIotA==
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id B65674388E
	for <op-tee@lists.trustedfirmware.org>; Fri, 18 Dec 2026 07:46:58 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Om1Qf99w;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5656F61B65;
	Fri, 18 Dec 2026 07:46:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 231CF1F000D9;
	Fri, 18 Dec 2026 07:46:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797580018;
	bh=Yi4iJzmbrnbSAZ/ldq8fc4GsE4Qkemy/v1GnKf8oyfs=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Om1Qf99wCTI6OqedJnaSwshsPXD9388G7r1VZc2O/AKBHhX8HqFqz2A/HcguHZj8e
	 jwmLcjgPlYabj6NgujE1V6zX2M3i8Qu6fBSxSn8PIgrk7pZHWuDDYx0hZaSzTmq+Sf
	 q6QlB7OLTPHNbitY//xgwVOPQ52uc9Vb0dqqqECHI6rJJZjaNtdDVJjgGU5YzOHdYA
	 iKg2GPhR/5V/KqLYSa63evtwWSjwRn9kXIX1XFRtx72l6d//fYt6eLb+fB9OrtmEBg
	 ZV8B0afYg7n/sIKyos//GIwnFFC0AEYUjJ2gFK8I2XECv6OxUKZnh/+hVztpqlDD8T
	 7nm76JiA3LaHQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] tee: optee: release the supplicant when its device
 file is closed
To: Arun Iyengar <aiyengar1990@gmail.com>
In-Reply-To: <20261115-optee-supp-close-v1-1-4e0b14f3a97c@gmail.com>
References: <20261115-optee-supp-close-v1-1-4e0b14f3a97c@gmail.com>
Date: Fri, 18 Dec 2026 13:16:52 +0530
Message-Id: <179758001228.13118.16175137213317397575.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=512; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=kkWtScXUD7WHwgz/ayT2xrqJkZh+YeSUa9mu2jCEMaE=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVnrzfYqT24t9LX6eseUFW3/+/y0j+/tPVeF5BNNsXe
 /FbVbHGHaUsDGJcDLJiiiypX79N2yb0rzbU6gQPzBxWJpAhDFycAjARA2WGf4rPOPcZZXau2jLD
 VvFMy5kJOx8c7I2U6jCMrn9gNtHajpnhf9acmo+ZjNPP3bj+oefYkv3PXA9caj9/antj8I4Fofp
 W3/gB
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-6.10 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	BAYES_HAM(-3.00)[99.99%];
	SUSPICIOUS_RECIPS(1.50)[];
	DWL_DNSWL_LOW(-1.00)[kernel.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	R_SPF_ALLOW(-0.20)[+ip4:172.105.4.254];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_IN_DNSWL_LOW(-0.10)[172.105.4.254:from];
	ARC_NA(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	ASN(0.00)[asn:63949, ipnet:172.105.0.0/19, country:SG];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_HAS_DN(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	ALIAS_RESOLVED(0.00)[];
	RCPT_COUNT_FIVE(0.00)[6];
	NEURAL_HAM(-0.00)[-1.000];
	DKIM_TRACE(0.00)[kernel.org:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: B65674388E
X-Spamd-Bar: ------
Message-ID-Hash: 26ZAUMQZSYV3S22VBTWRRZOHL4HKKWUB
X-Message-ID-Hash: 26ZAUMQZSYV3S22VBTWRRZOHL4HKKWUB
X-MailFrom: sumit.garg@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/26ZAUMQZSYV3S22VBTWRRZOHL4HKKWUB/>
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

> optee_supp_release() runs only on the context's last reference, which
> RPC shared memory can hold. If tee-supplicant exits during an RPC, the
> next request waits forever and a new tee-supplicant gets -EBUSY.
> 
> Detach the supplicant in .close_context instead.
> 
> Fixes: 217e0250cccb ("tee: use reference counting for tee_context")
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
