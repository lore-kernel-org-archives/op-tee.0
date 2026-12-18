Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A106606A331
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 10:22:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=OCfbiv1+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2BH4zIn
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id B71CE50399
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 10:22:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1797589350;
	bh=IOLAmxLrvhqmsGGHX7AD+WP3+Y5OwM4l/L1/khLKBnU=;
	h=Date:To:Subject:References:In-Reply-To:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=OCfbiv1+Dj9d1di+ClvCFVOP1VgXi0ACha7ckVEN+LVRvX8TOwSPQtl5OX19ImA8C
	 SEptaui5SJLjx11r/mizrph2PZ/Sw9wJVwdguGc/0XK+WtsqrkWMVsDmy3jOKUGuyx
	 pr1BTbyGlBL7VATfwPMNXARPhS+ZulsJ00wYyeuKjncZUQ1cZfCEuZIcCYfaD9Knp6
	 Q8AtdeXJPuuYueyuIOlQKL4urUCwD7qFNj5RUI8UFimLqWhwr9DsyTkrHZw2D92MIj
	 ecvpglUJGSICpBxNyhXGG6tPlW3yXMTIv3RkZy2hM6fs+OuqMZ1phNFQz/HQrZ4PDo
	 Aocn7A7tz/m2g==
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 80E0344FC6
	for <op-tee@lists.trustedfirmware.org>; Fri, 18 Dec 2026 10:22:25 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2BH4zIn;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D45C66252C;
	Fri, 18 Dec 2026 10:22:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8A8D1F00AE8;
	Fri, 18 Dec 2026 10:22:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797589344;
	bh=x5gKAHic79i4Lgqpbp/hZHo0SSPTD2bpNUKvU0k25DY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=N2BH4zIncDxoabzMxMoWJmJBJQ3m6WT9mtUyNOOsBs1mL4Ig7A0fvQU1ppNZevsfF
	 Q623KqaMk7XGzjhso3qjaEcsAn096v1RryeFxQ5LsvqW0mCDviGjIaaPOWoGVLiNyb
	 esV41Y9opPrM4iSD/LHNWJdCro4mdv4GBjItZeDtXH9wSaGUyoDAkmfA5rlKcqUNs9
	 QTPPGqsNNrMlVi9SlxsBsWqqi/OReoN4PIOkOlAkC9YrLUB3Vb70+tyFe4hJQA0f6W
	 2E0MpkAEf07bSR2wrlqJ6Zgc/iiTEBvO8pL35/SAAJLsvVVNq04ZtRXqUuWP+E4Zp3
	 jsXWIFxUd8HyA==
Date: Fri, 18 Dec 2026 10:22:19 +0000
To: Sumit Garg <sumit.garg@kernel.org>
Subject: Re: [PATCH 01/10] tee: qcomtee: Validate all parameters for
 TEE_OBJREF_NULL credentials
Message-ID: <20261218102219.GC13269@kernel.org>
References: <20261211104200.3403178-1-lee@kernel.org>
 <20261211104200.3403178-2-lee@kernel.org>
 <179758846734.13118.8308294436420697910.b4-review@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179758846734.13118.8308294436420697910.b4-review@b4>
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-7.33 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	BAYES_HAM(-2.23)[96.33%];
	DWL_DNSWL_LOW(-1.00)[kernel.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	R_SPF_ALLOW(-0.20)[+ip4:172.105.4.254];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_IN_DNSWL_LOW(-0.10)[172.105.4.254:from];
	ASN(0.00)[asn:63949, ipnet:172.105.0.0/19, country:SG];
	MISSING_XM_UA(0.00)[];
	TO_DN_SOME(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_TLS_LAST(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	MID_RHS_MATCH_FROM(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[7];
	DKIM_TRACE(0.00)[kernel.org:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 80E0344FC6
X-Spamd-Bar: -------
Message-ID-Hash: 2655KXZOWARMEJ2OQVWWUCWRVFIITLMQ
X-Message-ID-Hash: 2655KXZOWARMEJ2OQVWWUCWRVFIITLMQ
X-MailFrom: lee@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>, Jens Wiklander <jenswi@kernel.org>, linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/2655KXZOWARMEJ2OQVWWUCWRVFIITLMQ/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Lee Jones via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Lee Jones <lee@kernel.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026, Sumit Garg wrote:

> > qcomtee_root_object_check() only rejects TEE_OBJREF_NULL on
> > QCOMTEE_ROOT_OP_REG_WITH_CREDENTIALS when num_params == 2 and the input
> > and output object references appear in params[0] and params[1]
> > respectively.  Because qcomtee_prepare_msg() groups parameters by type
> > regardless of slot order, user space can bypass the check by reordering
> > the parameters or appending an extra parameter and register as a
> > privileged QTEE client.
> > 
> > Scan all num_params entries and reject any input object reference with
> > id == TEE_OBJREF_NULL.
> > 
> > Fixes: d6e290837e50 ("tee: add Qualcomm TEE driver")
> > Closes: https://sashiko.dev/#/bug/linux-c6fcee36-b47f-4110-a829-00e9a88dbc17
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Jones <lee@kernel.org>
> 
> Acked-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

Thanks for all of the reviews and comments.

I'll go through them and get another set out shortly.

-- 
Lee Jones
