Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C2DB606A681
	for <op-tee@archiver.kernel.org>; Fri, 11 Dec 2026 10:00:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=itB3P8/y
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 5A9214579F
	for <op-tee@archiver.kernel.org>; Fri, 11 Dec 2026 10:00:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1796983201;
	bh=d4rWAtWN9RvkWmuO5fNiKeSwp0Zu+TJSAqu6R6r5IU4=;
	h=To:Subject:Date:In-Reply-To:References:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=itB3P8/yltftytH4RHVgnDQrpYodMDxTpB2yBtAqNqr7etGcjIhLnEHEqdf6o41jo
	 8ZKwLbgomdUFDerAMiNd3xX1/Beg2+3nwz93NlF0zqjnG2/NJycUwjUE1paPPh3G5K
	 gX83mvjEW8o/6XFg+ptGZGwUWKyNopGmKPdKIOj5eUC9AAWQbtTIa6g8jiFG+DBpLx
	 q+QTGG4C51Wg92yiktLerNwscbysuhJ/KbeCprCkXIJ6n7Ux9kxuZkdBwCutc5PIzH
	 UTcf1Cx26UKxGDjaM0fiYpVcMXGR8riK+b01NDqdImjukBpsBNbBn4pRzqegwY6ndC
	 c9a0oGz7JSh7Q==
Received: from mail.auroraos.dev (unknown [95.181.193.9])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 4720644FB3
	for <op-tee@lists.trustedfirmware.org>; Fri, 11 Dec 2026 09:14:55 +0000 (UTC)
Received: from pc.tailf8c421.ts.net (77.37.240.142) by
 exch16.corp.auroraos.dev (10.189.209.38) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.1847.3; Fri, 11 Dec 2026 12:14:52 +0300
To: <jens.wiklander@oss.qualcomm.com>
Subject: Re: [PATCH v2] tee: shm: don't warn on oversized request in tee_dyn_shm_alloc_helper()
Date: Fri, 11 Dec 2026 12:13:31 +0300
Message-ID: <20261211091330.114504-2-g.osokin@auroraos.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <CAGgiveUr_1OX3qvq=kH9sdVggtgK8LyiSF5KDtCfGwqdxkRXew@mail.gmail.com>
References: <20261026150345.284404-1-g.osokin@auroraos.dev> <CAGgiveUr_1OX3qvq=kH9sdVggtgK8LyiSF5KDtCfGwqdxkRXew@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: exch16.corp.auroraos.dev (10.189.209.38) To
 exch16.corp.auroraos.dev (10.189.209.38)
X-Rspamd-Action: no action
X-Spamd-Result: default: False [2.57 / 15.00];
	BAYES_HAM(-2.73)[98.84%];
	HFILTER_HOSTNAME_UNKNOWN(2.50)[];
	RDNS_NONE(2.00)[];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[auroraos.dev,quarantine];
	R_SPF_ALLOW(-0.20)[+mx];
	ONCE_RECEIVED(0.10)[];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_COUNT_ONE(0.00)[1];
	SUSPICIOUS_AUTH_ORIGIN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	ASN(0.00)[asn:49063, ipnet:95.181.193.0/24, country:RU];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	NEURAL_SPAM(0.00)[1.000];
	RCVD_TLS_LAST(0.00)[];
	DNSWL_BLOCKED(0.00)[95.181.193.9:from];
	DIRECT_TO_MX(0.00)[git-send-email 2.54.0];
	FROM_EQ_ENVFROM(0.00)[];
	R_DKIM_NA(0.00)[];
	HAS_XOIP(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[7]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 4720644FB3
X-Spamd-Bar: ++
X-MailFrom: g.osokin@auroraos.dev
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0
Message-ID-Hash: T54LNY4A6RLO5INWFTGYIW324OT44LYK
X-Message-ID-Hash: T54LNY4A6RLO5INWFTGYIW324OT44LYK
X-Mailman-Approved-At: Fri, 11 Dec 2026 09:59:57 +0000
CC: sumit.garg@kernel.org, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, lvc-project@linuxtesting.org, Georgiy Osokin <g.osokin@auroraos.dev>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/T54LNY4A6RLO5INWFTGYIW324OT44LYK/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Georgiy Osokin via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Georgiy Osokin <g.osokin@auroraos.dev>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 10, 2026 at 02:21:14PM +0100, Jens Wiklander wrote:
> I missed this one, confusing it with the other "don't warn" patch.
> Looks good. Sumit, do you agree?

Seems like it got missed again, so I decided to remind.

Regards,
Georgiy
