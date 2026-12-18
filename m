Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B773606A332
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 08:04:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=yo5rn7tD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OK3BGi0n
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 711F550391
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 08:04:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1797581052;
	bh=TvKg1+qy15r/RvlHcvNv7lXS0ODMAY83Gz5LyCoxonU=;
	h=Subject:To:In-Reply-To:References:Date:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=yo5rn7tDAqy4UOEzARSij7oY/rBIisc/6qtoVpmswWaopuXa9ZmBl7iySRS8V8rBI
	 sBH3a60W8DKr/Oo7S4+tyJaXOpRrfwwwf0eMZXoZrNYITiziBEW++juVsV8bu6m6p3
	 VeD+jzqAzJYl4LRADna3p30RkCtCLrHptVY6BtNlqr5xKQoFYBH5CRAv8NulmUSgHF
	 jr7AS9YKjSptaxOyQqvWPrXRNyeei/r+s9tN1jP2Xq6SF9d/RKnEw0f85CQluaXwdr
	 P0cCaKXsO4q/HprsXpc4qpj9gMfjxCAlnr4QMaWX+sm0LMDdSiYyqzecqu5+N/DhYe
	 KLQHVSoREDv7g==
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 93CD150393
	for <op-tee@lists.trustedfirmware.org>; Fri, 18 Dec 2026 08:03:43 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OK3BGi0n;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F1F79458F8;
	Fri, 18 Dec 2026 08:03:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 082311F000DB;
	Fri, 18 Dec 2026 08:03:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797581022;
	bh=3KOyjmWzadSX0Ei6RDqW4qDkZD1wUCV+XcSKh7/V9lw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=OK3BGi0nUgyJCbGx6biF5yD5kb2rTZhICi8tQ9v40Pa3a1wjoek9Gi/ODSBfksV+9
	 OOnNLKjpv8YH2LZGo/+UaivwMhepJHz/vwxy3zSu/WDWOQmaVrTX29S/1AMgV31NAz
	 8ILXjxG3KKq9+A3OoXSTVEbzSLEuxEyV4v2yOcvNpat+eIJOskKHh/aEbQPmCWGEDm
	 8H61Bf50gBs+EDH3AHbTo31rFKsmxcGHPWBmj/FDcvGxKqb9WUtPdB9n/5THdK4xQ+
	 EWGL/fTtNNijKqWFBWK7MhdGIzcJKqCryIs6L6JQEJ2eUXw7B0pzv1dHVYK+vL6Rfd
	 wAdEeJpPEW7CQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 2/2] rpmb: add a virtio RPMB device driver
To: Haruka Kuze <harukak@zohomail.eu>
In-Reply-To: <20261030133000.24147-3-harukak@zohomail.eu>
References: <20261030133000.24147-1-harukak@zohomail.eu>
 <20261030133000.24147-3-harukak@zohomail.eu>
Date: Fri, 18 Dec 2026 13:33:24 +0530
Message-Id: <179758100449.13118.3976114235222238937.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1056; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=TvKg1+qy15r/RvlHcvNv7lXS0ODMAY83Gz5LyCoxonU=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVXlxmYZf8/vxNljcjP5dwffjucputsl5bFa/XTbJRz
 Mjcdry0o5SFQYyLQVZMkSX167dp24T+1YZaneCBmcPKBDKEgYtTACYy/SYjw77sj9mVGXnH1vul
 xVpo2J9cc7D8HWNZ8EnteTZaR3s2FDEyLOC+KJb0eO7bjh4v8zmxCZ3zr/5syTaofRoTlG45i9G
 JAQA=
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-7.50 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	BAYES_HAM(-3.00)[99.98%];
	DWL_DNSWL_LOW(-1.00)[kernel.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	R_SPF_ALLOW(-0.20)[+ip4:172.234.252.31:c];
	MIME_GOOD(-0.10)[text/plain];
	TO_DN_SOME(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[172.234.252.31:from];
	ARC_NA(0.00)[];
	ASN(0.00)[asn:63949, ipnet:172.234.224.0/19, country:SG];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_TWELVE(0.00)[16];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	DNSWL_BLOCKED(0.00)[100.103.45.18:received];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[kernel.org,redhat.com,arndb.de,linuxfoundation.org,gmail.com,linux.alibaba.com,linaro.org,sandisk.com,oss.qualcomm.com,lists.linux.dev,lists.trustedfirmware.org,vger.kernel.org];
	RCVD_TLS_LAST(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DKIM_TRACE(0.00)[kernel.org:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 93CD150393
X-Spamd-Bar: -------
Message-ID-Hash: BSM6G3H2T5TPDKPNA7YLSZ6FNHXNIHJG
X-Message-ID-Hash: BSM6G3H2T5TPDKPNA7YLSZ6FNHXNIHJG
X-MailFrom: sumit.garg@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Jens Wiklander <jenswi@kernel.org>, "Michael S . Tsirkin" <mst@redhat.com>, Arnd Bergmann <arnd@arndb.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jason Wang <jasowangio@gmail.com>, =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Sumit Garg <sumit.garg@kernel.org>, =?utf-8?q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>, Tomas Winkler <tomas.winkler@sandisk.com>, Ulf Hansson <ulfh@kernel.org>, Harald Mommer <harald.mommer@oss.qualcomm.com>, virtualization@lists.linux.dev, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/BSM6G3H2T5TPDKPNA7YLSZ6FNHXNIHJG/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Sumit Garg via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Sumit Garg <sumit.garg@kernel.org>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> No driver exists for virtio-rpmb devices (virtio ID 28), so OP-TEE
> running in a guest can not use them.
> 
> This registers the virtio-rpmb devices found with the RPMB sub-system.
> Each request is done in one transfer on request queue, and for key
> programming and data writing a result read frame is appended so that
> the device can return the result.
> 
> These frames are copied since the caller's buffers are not always
> usable for DMA.
> 
> These frames follow the emmc definition, so that the device is
> registered as RPMB_TYPE_EMMC. The device has no identifier of own, so
> that a fixed dev_id is used for the key derivation for the device.

I don't think piggy bank on eMMC type for VIRTIO RPMB is the right thing
to do. Is there a real VIRTIO spec for RPMB yet? If there isn't then
propose for that one before.

VIRTIO RPMB should be agnostic to storage media specific RPMB frames, it
should work transparently whether underlying storage is eMMC, UFS, NVMe
etc.

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
