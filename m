Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5943D606A33B
	for <op-tee@archiver.kernel.org>; Wed,  2 Dec 2026 09:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=crqkuAwN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KEuZNEUP
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id A7AF845523
	for <op-tee@archiver.kernel.org>; Wed,  2 Dec 2026 09:59:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1796205581;
	bh=HGpfFHXp1nT82RiulT6BWJneJSUlH52VsedsJq/DABI=;
	h=Date:To:Subject:References:In-Reply-To:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=crqkuAwNaWEWw0OawZY0e0bA8C9IfPZWAH8wgPqfN8hARziHgTMgPfAzAx8MNFwIa
	 UoWzoPrDAiFoCKWpkJJx+vYXzOCU2tQrDQl96SX8c3ZTU5rdTMNqwKpqL9Pg85M331
	 T53WaxsVZiNoIOdyOSflknChp5anGrW9w9oCzMViIZSPE5G95nMVH1IFCxxM9ixNmU
	 bEM84kyVZd4r6+h5SQxsd52L7AJzpzYIlqAkn8pTOU4LsULmBzlzWlSR4stbZCIldp
	 uW/It2V/201cMmdd4sfKQdeFyxrzh8KYI8Toq2vRhv/LqiYsMAZvPKVtGPfek4mnHj
	 YSZ/DmFodbLBw==
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id A9F0D43E40
	for <op-tee@lists.trustedfirmware.org>; Wed,  2 Dec 2026 09:59:36 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KEuZNEUP;
	dkim-atps=neutral
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso15471458a12.1
        for <op-tee@lists.trustedfirmware.org>; Wed, 02 Dec 2026 01:59:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796205575; x=1796810375; darn=lists.trustedfirmware.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d0l4Pp8yl2BrZNohp5nzeRYdCA8IyCX7ZKHkF9uaS9I=;
        b=KEuZNEUP8q/tGVEkJwxJoHDKyDufxsAOZRAQaeUSIIlBo14U5e6LFbN7JFKbtGIJrf
         FxsqRJ2OEeu1rLIkCoae/oZI9tauBFCoAhbrM9ZEutHc7rzxM3RKg36KP7Ruh9YtJNfX
         NVnMbcDeX6QtrxSYmtCDUVOJJtx2ypUsd9Yl/282Zc1ilRbUm/pKZQlm+R9zr2MHxWSV
         QE43uHZNP2+GZFZ5sAxm5SWwOcKRtfrx78dxEu6ldjn3wjwDPF5DMkBLD1roxCkAOhm3
         LSY47cTfQ1MnJBDhBmr6QsdYySLK+2CyE9/Or2ftXon8HOFFxp7zNF433cfKg04oGJr8
         V4fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205575; x=1796810375;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d0l4Pp8yl2BrZNohp5nzeRYdCA8IyCX7ZKHkF9uaS9I=;
        b=IBfefvCOE/1Zr7zFaUUeG+4yRtjTCLaUOT0/pHY/90EgV1ONrHP/CfYbrZCkw02FOW
         c5ZWVtnp9zeZ2KlH2urJkMIKz7lTssGRD+BFVkVHpb4/c94MwQ6Q3LH+Eu0K1TtUhJEC
         KcYErAJ8FhDLlGQYezb6zpzfOqg3+npMhrNjtbCAnhQS07nOpxf5UxTVcOyW+gjnXUjt
         trh1axfcPc0Xx+qj6p8W3kFIiuVLKuBsPVvxt2gqm2uzbeRKhbzDIlZE9edjC5zYWYsS
         HE3hs7FpCeQTDtto3TyEpUIOm4960O43XBBcugQt6mGpmqF13LVF5M46XHV7ciw2ZlDs
         PxVw==
X-Forwarded-Encrypted: i=1; AL+hErEGcckFXyr6LtombIuE4h4ZYDeLn5qrOq9WAoQX+EVeIWMjN8j+eOpEQ0/hlZVa9wrtsIJ94Vw=@lists.trustedfirmware.org
X-Gm-Message-State: APuU4Z/p093Jmw0sgI382a6E9yBQBi/tQnGyWMNtzWxfUdEaMsWHJb+K
	mC8wnymSKkRJd3IGfaL1RGICSdn5QSvXz3VheJnaWLvhnr+uWVXlqtGIP4v91hrX2w==
X-Gm-Gg: AZFdTZcIK/T55Dd0pXMw4s87CKfozoP+Z8wz+5t8qLNB/ibHLoKYOJJQQQEPEGOUg/6
	wY6D50OeIOcoTiyvaZw62Sgw4J76TR3zh3fW5i1/U2L4MezhMceHpun/INQ/4sdd6DfD/+OzuNF
	HVFVtNDu9tcqnhDMZb7udyyozAX0/pnPxng39BqvxNDa52ndooF34OAK6trdkj6PFkxRc7V2TkX
	5V/PW6cIRCOFc2FDez70oDlrQcPo/C80YYBQTQ3cwYJl2odJ+4R8/PloQXyKSkn9Q0qw5ZACGqO
	gs3w9I60mu1nlMWc9QAZoLnno08s2dE//O7uKKCwR8Fm5dIPokG0xoESmUzG+Ra55iNhhPB1LL2
	i/jk5YtywYE3/1Q+iI3Unlco3fYjCg+rKh0CcrTsXR/0Ur4Jpr5DbuKikbPJdONmTzFZJRS27LE
	s6ymQQaIZ7eQr2GeLH3QqU6IRA0o+bE+5kBl1rISk9G526z8YSLxazOZt5KWLhrTLCEgQhITTDj
	qnT6EnAPjnjDs5GYdqTlDqvT1m61tZnQDvaVoSa04K9T6jP8v7nvpXc8530NHK2e11eDabO6SNB
	esQLHvJWOlmrnKhjiVeZtYb+8ilTA8eK//ZjPSWm6MCNJCkEFfe80/snwdOjda05UTLpf/KUyQE
	Y6QaUyLSRAHQz2cHyRVnX
X-Received: by 2002:aa7:df08:0:b0:6bc:5f9e:cf15 with SMTP id 4fb4d7f45d1cf-6bc5f9ed382mr1125037a12.32.1796205574973;
        Wed, 02 Dec 2026 01:59:34 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba854bed08sm14341535a12.30.2026.12.02.01.59.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:59:33 -0800 (PST)
Date: Wed, 2 Dec 2026 09:59:30 +0000
To: Sumit Garg <sumit.garg@kernel.org>
Subject: Re: [PATCH v3 0/8] arm64: Unmap FF-A lent memory from direct map
Message-ID: <aw_sAlZK4LKIF2BN@google.com>
References: <20261111110738.872947-1-vdonnefort@google.com>
 <179578166371.172025.10770561998032628043.b4-review@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179578166371.172025.10770561998032628043.b4-review@b4>
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-2.50 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	SUSPICIOUS_RECIPS(1.50)[];
	DMARC_POLICY_ALLOW(-0.50)[google.com,reject];
	R_SPF_ALLOW(-0.20)[+ip4:209.85.128.0/17];
	R_DKIM_ALLOW(-0.20)[google.com:s=20260707];
	MIME_GOOD(-0.10)[text/plain];
	DKIM_TRACE(0.00)[google.com:+];
	MISSING_XM_UA(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[25];
	ASN(0.00)[asn:15169, ipnet:209.85.128.0/17, country:US];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RWL_MAILSPIKE_POSSIBLE(0.00)[209.85.208.44:from];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	ALIAS_RESOLVED(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	TAGGED_RCPT(0.00)[dt];
	DWL_DNSWL_BLOCKED(0.00)[google.com:dkim];
	RCVD_IN_DNSWL_NONE(0.00)[209.85.208.44:from]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: A9F0D43E40
X-Spamd-Bar: --
Message-ID-Hash: BGUPPE5L3RJKKVTEOTZNMYP67ZGSRGQM
X-Message-ID-Hash: BGUPPE5L3RJKKVTEOTZNMYP67ZGSRGQM
X-MailFrom: vdonnefort@google.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, mark.rutland@arm.com, robin.murphy@arm.com, hch@lst.de, ryan.roberts@arm.com, sudeep.holla@kernel.org, ardb@kernel.org, thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/BGUPPE5L3RJKKVTEOTZNMYP67ZGSRGQM/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Vincent Donnefort via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Vincent Donnefort <vdonnefort@google.com>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 05:44:23PM +0530, Sumit Garg wrote:
> > This series is a follow-up to the discussion that has started here [1].
> > 
> > When memory is lent to the Secure world via FF-A, CPU speculative
> > accesses from NS to the lent pages can still occur as long as it retains
> > a cacheable mapping to it.
> 
> One thing I forgot to ask during last review, in case of hypervisor
> support like pKVM how are going to handle unmap from stage-2? As I can
> see from code pKVM doesn't support FF-A lend calls to unmap pages from
> stage-2.
> 
> I think overall it is important to unmap memory from both stage-1 and
> stage-2 to avoid CPU speculative accesses from NS when memory is lent to
> the secure world. Is there plan to support stage-2 unmapping like in
> case of pKVM?

Unmapping from the stage-1 is enough to protect against speculative accesses.

Android's pKVM has an option to unmap from the stage-2 and getting rid of it was
the original intent for this series. The hypervisor really isn't the place to do
the unmapping. The platform should be able to work without the need for a
hypervisor.

-- 
Vincent

> 
> -Sumit
> 
> -- 
> Sumit Garg <sumit.garg@kernel.org>
