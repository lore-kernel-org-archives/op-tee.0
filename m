Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C536606A336
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 08:03:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=dVVnpNX7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q2Q+XwlO
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 8385D50387
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 08:03:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1797581023;
	bh=vOCMR6qo0/Lpp7fdU7flf8lmYZXJrn1FQGUgirxJMoM=;
	h=Subject:To:In-Reply-To:References:Date:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=dVVnpNX7/gQBM1LpkZLGFQVS1vVsxatUpn7vRAg2tTMVQePj+HGBvpJ0z61JhEB7D
	 NztLmwgOJcYu+DUhTCtbrXMG1LfJpyurucNImkDRVJBeOfNQmK5iZl3ojDK/8ZQkwB
	 GyEvH5ZQDvmuhbOsTq//+erJThbjZkzC8GeLNi4O//mgAnI07OFfYvp/mSAlayWsdE
	 S+xWVL8D+vUzhe8tE2Gvqa4nEiI0doC2dWw3mRcmfHa32bB3r6//6YFXCwgeWyXtXZ
	 Ts2bOHYW3cXtP52Liw3W5OCNjKQ227E1yE0CvfkSTqdwtiTcPAKOO1gi7lxjkio0hJ
	 8Bxj4ZlubK98Q==
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 62A0F4388E
	for <op-tee@lists.trustedfirmware.org>; Fri, 18 Dec 2026 08:03:38 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q2Q+XwlO;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A18A061B65;
	Fri, 18 Dec 2026 08:03:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C2B31F000D9;
	Fri, 18 Dec 2026 08:03:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797581017;
	bh=Kk0BW72dOVBmHJAFgWpoJRik1kZkePo36nWJI7D0lAM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Q2Q+XwlO5lNE3/QURmEt5B+Hr2jddvhcq1r9MgE3ujiaspi5larY5ONMU8leowWzZ
	 MXBuOijlV/aRCchExG1kuubsbjJMD8tnYeQUmmN/MGd7c74qldryU7WfJd0ZaTxisO
	 E9WzR1zRTAKuCiz4RZGZE0zIHISICLRwaR3oUt/fAWNLh+YZ1utDi+sj68CUR+zCcr
	 vHB399mRdyQR9LSTkeRUPXAhzQSRMHaJ81IBl7Gigy7SasiDM58b4z7o8/sir48t2k
	 GAiiG9Wy/JhaEAOSw5L1LNMebhPJZ9XY8dWMKHe104RM+y+5SuMCeHa/ss8qhY6p+O
	 oba9t62fYDrfA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 1/2] rpmb: stop the routing after unregister
To: Haruka Kuze <harukak@zohomail.eu>
In-Reply-To: <20261030133000.24147-2-harukak@zohomail.eu>
References: <20261030133000.24147-1-harukak@zohomail.eu>
 <20261030133000.24147-2-harukak@zohomail.eu>
Date: Fri, 18 Dec 2026 13:33:24 +0530
Message-Id: <179758100449.13118.8692518813365326203.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=754; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=vOCMR6qo0/Lpp7fdU7flf8lmYZXJrn1FQGUgirxJMoM=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVXpx/qXzrbfEJy9j7PxY+LDiZp7um2q3r9FXn1JeXl
 zlevb2jpaOUhUGMi0FWTJEl9eu3aduE/tWGWp3ggZnDygQyhIGLUwAm0uXE8L9m8slmNxO73fqx
 7PoZNz7cC3MXn8azX6vjhrJR3ULHPidGhoULdnNnPFWYJPg9Yfn8qZfm3Tv97Ncx6y9B/zec67C
 +9ZIXAA==
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-7.54 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	BAYES_HAM(-2.94)[99.76%];
	DWL_DNSWL_LOW(-1.00)[kernel.org:dkim];
	MID_RHS_NOT_FQDN(0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	R_SPF_ALLOW(-0.20)[+ip4:172.105.4.254];
	RCVD_IN_DNSWL_LOW(-0.10)[172.105.4.254:from];
	MIME_GOOD(-0.10)[text/plain];
	TO_DN_SOME(0.00)[];
	ASN(0.00)[asn:63949, ipnet:172.105.0.0/19, country:SG];
	RCPT_COUNT_TWELVE(0.00)[16];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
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
X-Rspamd-Queue-Id: 62A0F4388E
X-Spamd-Bar: -------
Message-ID-Hash: NXY4T2FDLOJ36RV3UF5VWBQYSYELSW57
X-Message-ID-Hash: NXY4T2FDLOJ36RV3UF5VWBQYSYELSW57
X-MailFrom: sumit.garg@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Jens Wiklander <jenswi@kernel.org>, "Michael S . Tsirkin" <mst@redhat.com>, Arnd Bergmann <arnd@arndb.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jason Wang <jasowangio@gmail.com>, =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Sumit Garg <sumit.garg@kernel.org>, =?utf-8?q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>, Tomas Winkler <tomas.winkler@sandisk.com>, Ulf Hansson <ulfh@kernel.org>, Harald Mommer <harald.mommer@oss.qualcomm.com>, virtualization@lists.linux.dev, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/NXY4T2FDLOJ36RV3UF5VWBQYSYELSW57/>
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

> OP-TEE has a reference of RPMB device it used. So, it can route
> frames through the device after rpmb_dev_unregister() is called.
> Therefore, the parent device passed to route_frames() can be
> already freed, for example, mmc_blk_remove_rpmb_part() drops the
> last reference after rpmb unregister.
> 
> This patch clears the route_frames when the device is going to
> be removed by getting new rwsem and makes rpmb_route_frames()
> return -ENODEV if the device is gone.
> 
> Fixes: 1e9046e3a154 ("rpmb: add Replay Protected Memory Block (RPMB) subsystem")
> Assisted-by: LLM
> Signed-off-by: Haruka Kuze <harukak@zohomail.eu>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
