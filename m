Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64F5B606A331
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 10:08:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=0MYW1fJT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PV3oKY0C
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id BEA0550392
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 10:08:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1797588516;
	bh=fw1Akl1sNEJWXLzcAmwaHfOV91pL+Qinr5i93bv6HuI=;
	h=Subject:To:In-Reply-To:References:Date:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=0MYW1fJTM1nJEoLn+KUK8yQr7gElMxe1MUZQ8KCHHQP72wRdP7ews+c8GRNJXGKNx
	 c4vmksp8NrHD2YM4XTTYvXLqM2f2QqceAfSTA/W/jmKEklq4cqkRuza+xHdtEnRtKI
	 h9RwJc5tdlnrE0EwTwenGlOp//3N6htv4kbLp99e4PSOvzZI2JJDLKUP/RjTyd1AM9
	 bvRihuNlDjpWyA8FlRmeAA1CfogfHggz7tqSO0AAPfpczX6hDG70Pj+yL28B6Lpysg
	 YlnljdBtTzduv6YAji2DYm/N+7x6K7b5RFIb2foeNP7SJ4VoohXvEu86J1Ml1Gk/8c
	 80vH4S1Q7y4og==
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id ED35550352
	for <op-tee@lists.trustedfirmware.org>; Fri, 18 Dec 2026 10:08:04 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PV3oKY0C;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B00B16129A;
	Fri, 18 Dec 2026 10:08:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E90CA1F000D9;
	Fri, 18 Dec 2026 10:08:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797588484;
	bh=fMroyFe+TjhGbOBQPm+FFj94Da4NxSPXEtYSHpPomD0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=PV3oKY0C1AOGiFoQdimUtFz02q0wrDih7w4rNPoXN6tebMovJLmOl9MC0VL8tCf1S
	 Z966pHjvbaoopzY/3KAJBG5MCS8VgKQlcpeZhbzj92+1F+JrIv94EyqFgxcEGxeR9Z
	 pN/UlkOTzIMKaaIi04XKv09a8DHw7X44l4DcNk9VcxPBmdh++GST42Trz2G313nUQC
	 l+GkouGrANhN4YrsRTHadaPgv447GlQ/ApX5dSfc4POBkOXMQp0sTDcLmeJOJ7eAYv
	 pt1kWjmr4C39ZN5JZm/7jo6cwT0tjJGaf1FYSOsLzWeET3X9kaghmBe3JnUmXVwCTr
	 qPIiSC8XrHo3A==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 02/10] tee: qcomtee: Release input objects rather than
 input buffers on error
To: Lee Jones <lee@kernel.org>
In-Reply-To: <20261211104200.3403178-3-lee@kernel.org>
References: <20261211104200.3403178-1-lee@kernel.org>
 <20261211104200.3403178-3-lee@kernel.org>
Date: Fri, 18 Dec 2026 15:37:47 +0530
Message-Id: <179758846735.13118.9967122855252386520.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=768; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=fw1Akl1sNEJWXLzcAmwaHfOV91pL+Qinr5i93bv6HuI=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVWX8zKtxpuuK4Wcfph25B47rMZc2ltdds1742mSEkF
 lN9LeBtRykLgxgXg6yYIkvq12/Ttgn9qw21OsEDM4eVCWQIAxenAEzkYDDDX+mUGudQnajN0Uvz
 V0xfIZdrk39uSZLNlRk1bx9dUZSo2MXIsKvSdP2r6VXXfXcUdi87dDeB08FT5eD27PDlrsebyo9
 VsgMA
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-7.60 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	BAYES_HAM(-3.00)[99.99%];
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
X-Rspamd-Queue-Id: ED35550352
X-Spamd-Bar: -------
Message-ID-Hash: NO4DRBGHPXU7XLB5TY6U67C3U2E6MREC
X-Message-ID-Hash: NO4DRBGHPXU7XLB5TY6U67C3U2E6MREC
X-MailFrom: sumit.garg@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>, Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/NO4DRBGHPXU7XLB5TY6U67C3U2E6MREC/>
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

> When qcomtee_prepare_args() fails inside qcomtee_cb_object_invoke(),
> the error path intends to drop references on input objects but uses
> qcomtee_arg_for_each_input_buffer() instead of
> qcomtee_arg_for_each_input_object().  Because struct qcomtee_arg stores
> buffers and objects in a union, this passes buffer pointers to
> qcomtee_object_put() and leaks any input objects.
> 
> Use qcomtee_arg_for_each_input_object() instead.
> 
> Fixes: d6e290837e50 ("tee: add Qualcomm TEE driver")
> Closes: https://sashiko.dev/#/bug/linux-72f448a2-7ab4-432a-94c1-5a2820c737f5
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
