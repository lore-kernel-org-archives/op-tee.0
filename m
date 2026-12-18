Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD9D606A32E
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 07:17:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=BiQn0D2M;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FB/7M2Xn
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id B19F250387
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 07:17:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1797578265;
	bh=e8NAGOHAkngZppEbU9+aeKE0f1jNBqJ49uDa2bg+0jM=;
	h=Subject:To:In-Reply-To:References:Date:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=BiQn0D2MaJc5omfi2Shgtrt1Y2eXjHEUMhy8aZm4kWXpT44xHcMT6u1IsiaMANFER
	 m2hiz1Zw4xCcV++aXOd2/8i7PhkwIvOjgkXnBpfoI8lH2Gpd7jnt+AOW8urht0888R
	 bEwCMm45D26aBFhs6JfubpyMJg8bm9Wtb61YRw2L+/6Y5V5T6MChd0X8XK7LepkM9W
	 PzjIm7I2BomDeD3Tu8jy0+7kNyG+1GM5udENduAvlBk97oDWXNjVzxrQCCkXowAPug
	 tYSe6V8jAUFx4G7XxMN4Mk7+fow10yv/w41sjlldjkWoIUdnT35rjLwlTKPlTSm+++
	 er9uDWjRpaAZg==
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 9CA1F4388E
	for <op-tee@lists.trustedfirmware.org>; Fri, 18 Dec 2026 07:17:41 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FB/7M2Xn;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 10F9360087;
	Fri, 18 Dec 2026 07:17:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C7111F000D9;
	Fri, 18 Dec 2026 07:17:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797578260;
	bh=MXYgqUtD9i1ac4KyxDgk1faavBk/v+clRfqsEN1cW2c=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=FB/7M2XnNzRqOFEUN5H+YdpdVGgboaq01QjdAz4S2ZxFSLqa0zzykg0TD7RpOFRkh
	 5MxcjfVfYJcs72PE4Cv4q9/GeZhqvmGX/scdb0RNihPpViO1RIi86PvqHgVhjLjmIq
	 dc6myUS99l9Tr+5eYA9/i1NJ04hUoWJTFzlvBCjgFRwE367XwYmkjo8Q8OK0xRQmO+
	 VyahnYQ80mcgysSVlQeHYfMor+d7PsM6jlPSf6ZGmcb+BTVwXpFzAAtlY9y4X/d9Ty
	 Z+UqNfUqP2eIFzgPBMN0/B6AF+g1PwHFnAOO1oS7lq47UmKTVgkbtOX7Sf2BW54oiS
	 e3VXiqp8cdSbw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 1/3] tee: qcomtee: Register qcom.tz.tpm service for
 discovery
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <20261120-tpm_qcom_driver-v5-1-3d9321ace107@oss.qualcomm.com>
References: <20261120-tpm_qcom_driver-v5-0-3d9321ace107@oss.qualcomm.com>
 <20261120-tpm_qcom_driver-v5-1-3d9321ace107@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:47:33 +0530
Message-Id: <179757825318.126338.12637515695913955343.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=407; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=e8NAGOHAkngZppEbU9+aeKE0f1jNBqJ49uDa2bg+0jM=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJV7glMqz/aqHkh1cpg70mrJbG5Gx7MWD9Z79iEg3Pmn
 z64/YhacEcpC4MYF4OsmCJL6tdv07YJ/asNtTrBAzOHlQlkCAMXpwBMxDaB4X9UVcbhTO5G1t6w
 CUl+jw/tZmpRrLC76riK6X3YGS5P/2OMDH/4Xq5I835Z8mMf5/XYl/PKkyeeuXHVgf9bl2qyUgV
 bAAcA
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-7.57 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	BAYES_HAM(-2.97)[99.89%];
	DWL_DNSWL_LOW(-1.00)[kernel.org:dkim];
	MID_RHS_NOT_FQDN(0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	R_SPF_ALLOW(-0.20)[+ip4:172.105.4.254:c];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_IN_DNSWL_LOW(-0.10)[172.105.4.254:from];
	ASN(0.00)[asn:63949, ipnet:172.105.0.0/19, country:SG];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[oss.qualcomm.com,kernel.org,gmx.de,ziepe.ca,vger.kernel.org,lists.trustedfirmware.org];
	RCPT_COUNT_SEVEN(0.00)[11];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DNSWL_BLOCKED(0.00)[100.103.45.18:received];
	DKIM_TRACE(0.00)[kernel.org:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 9CA1F4388E
X-Spamd-Bar: -------
Message-ID-Hash: FIWQUDJ7YMRU73ND47ZUY36QQL2FRQC3
X-Message-ID-Hash: FIWQUDJ7YMRU73ND47ZUY36QQL2FRQC3
X-MailFrom: sumit.garg@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>, Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, Peter Huewe <peterhuewe@gmx.de>, Jarkko Sakkinen <jarkko@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>, linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, linux-integrity@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/FIWQUDJ7YMRU73ND47ZUY36QQL2FRQC3/>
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

> Add "qcom.tz.tpm" (QCOMTEE_TPM_UID) to qtee_services[] so the TPM TA
> is enumerated as a TEE-bus device, allowing a client driver to bind to
> it via its generated UUID.
> 
> Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
