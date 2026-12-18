Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A0FC606A32D
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 10:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=c00J0I93;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZPKtFz/o
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id BF28B50392
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 10:12:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1797588721;
	bh=/PhbcaONbjUyXD/IYToHMU3NRL6vPyDsKn+Isx8fMi8=;
	h=Subject:To:In-Reply-To:References:Date:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=c00J0I93UgnYR88X03YCsGNZw3EyDZR78GwEH5Ftofgtzt9KRrAsL5BwvNx3t6qZu
	 RGG2ZibSHALY67R+5GYeHuERJhDPoxHX9Dm+xtNYqnZeRKRr+QtXHu9mu7i7p4RWIc
	 Mt3e8AMmCFAltieCmj0UPH6br12299pdg50zWyOQJ1WEty/+e9O3TBaJz8w1Xbgg3G
	 ACwMxfbG28m0TodrIbzyjmCPqitvI6Lsk1anLSqojCc+4BCuVKAvLOHFjl7nmnBgQd
	 S37H/BG6CZ22TQPp6QXulcGDqAcBnACcxeBuqHCs5+gN4IZwzllyZxIDe9PR9xSRx3
	 p8PwfQ5jvsGTw==
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id E25A450384
	for <op-tee@lists.trustedfirmware.org>; Fri, 18 Dec 2026 10:08:25 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZPKtFz/o;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A3FCC6253A;
	Fri, 18 Dec 2026 10:08:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29AF41F000DD;
	Fri, 18 Dec 2026 10:08:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797588505;
	bh=Nck3nkdmtD0Pf8Ap0ztP8FjSTF0aESQcOFLysbuXTUY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=ZPKtFz/o9PsUQdr2wqQIA+kHabag/o7/rCDC8AHzXyKmwTfe/Pm3yTgQpKfGhLMsv
	 AxlVmhsF2EsMkExkCSA1psmlCYXKShe+KIkiJfZss5CnO6OKFKgs1dD62ZjXzya4nw
	 ZFL17VnH9yj3dxEpyp+AddNBRORcpuQFxffZEd+52KSS43CYELqHj1ucpQ7H+Ylbad
	 p2rbSzI1BcZ6Pg9J6qBORHaeWo14VOIVNksKYoAduRRuQyYdo1YP7XjJQwApQxHr5P
	 h0oT0tahtzUTX3mZYJSMONBqa9f+NYm9UySWHt39uUfMOQP4JyK6Ae+WQ6ulQn1RJp
	 Ho3Bi4gPA2WxA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 09/10] tee: optee: Preserve notification arriving
 concurrently with wait timeout
To: Lee Jones <lee@kernel.org>
In-Reply-To: <20261211104200.3403178-10-lee@kernel.org>
References: <20261211104200.3403178-1-lee@kernel.org>
 <20261211104200.3403178-10-lee@kernel.org>
Date: Fri, 18 Dec 2026 15:37:47 +0530
Message-Id: <179758846735.13118.11495934698585032033.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=900; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=/PhbcaONbjUyXD/IYToHMU3NRL6vPyDsKn+Isx8fMi8=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVWf/+VVj6jUt/qpnsBQb2iVLrBdftvzHn1F6blL3mB
 kX/lOKqO0pZGMS4GGTFFFlSv36btk3oX22o1QkemDmsTCBDGLg4BWAieeyMDJduuAboBmzRbWDv
 DD+y6Z5+wP+HP950dISw2H2RVZPdbM3wTydnUSef5MEGjtVxdt3vDydw/s2PFz+wS8f7L1+GaM1
 LNgA=
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-7.58 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	BAYES_HAM(-2.98)[99.93%];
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
	RCPT_COUNT_SEVEN(0.00)[7];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DKIM_TRACE(0.00)[kernel.org:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: E25A450384
X-Spamd-Bar: -------
Message-ID-Hash: 3GCZFGQ2MXQQAA4TINMCRO3ALRIPNETG
X-Message-ID-Hash: 3GCZFGQ2MXQQAA4TINMCRO3ALRIPNETG
X-MailFrom: sumit.garg@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, Gavin Liu <gavin.liu@mediatek.com>, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/3GCZFGQ2MXQQAA4TINMCRO3ALRIPNETG/>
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

> In optee_notif_wait(), if wait_for_completion_timeout() times out and
> optee_notif_send() delivers the notification before optee->notif.lock
> is reacquired, optee_notif_wait() still returns -ETIMEDOUT and removes
> the entry, silently losing the delivered notification.
> 
> Check try_wait_for_completion(&entry->c) after reacquiring
> optee->notif.lock and clear the -ETIMEDOUT error if a completion
> arrived in the race window.
> 
> Fixes: 14ca6401d870 ("optee: add timeout value to optee_notif_wait() to support timeout")
> Closes: https://sashiko.dev/#/bug/linux-f8336f88-5583-4ce3-84db-1dd236ce0fa0
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

I don't see this fix as reasonable, timeout window is meant for
notification to be received within it. What caching it afterwards adds
value here?

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
