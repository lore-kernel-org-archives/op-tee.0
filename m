Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2788606A322
	for <op-tee@archiver.kernel.org>; Wed,  2 Dec 2026 10:00:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=KbcpxzKg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lawoIxeB
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 1A55E4551C
	for <op-tee@archiver.kernel.org>; Wed,  2 Dec 2026 10:00:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1796205659;
	bh=85Mvn+krGTpan7MuNRTuIj9ZMGR1NJKO+152g8ZIviM=;
	h=Date:To:Subject:References:In-Reply-To:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=KbcpxzKgiQ3QtfGE7f2eoXS46fVC8Y3MAuzCq6QdhIFc70pDTnd18bSdf0BLIisMd
	 5UxO0J5Minu2JAzDtGp3dasWK4/5w1lHJFAHeZ7igphyPif2Skau4fvdlgZ+lnqDHj
	 k+YMMYRhGIerkgIy98KZ4IkbJr6gn0PBkxsU9cOSMCfzACHoayVeW4saLZ246yMQkk
	 +oSCtOK2wCCDE2iX46Y0hx9W77jTHqS39vTnkg6mmD8wZzo9E+6fQZM51zJw1/VCzX
	 XD0ASsuxrTaehnBmB1JGuXqkbup/1aBvm5T+7Ie2XFMjjDZbTEEnBWqCwanFLK78um
	 nf9YierlUnI4g==
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 158C543E40
	for <op-tee@lists.trustedfirmware.org>; Wed,  2 Dec 2026 10:00:54 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lawoIxeB;
	dkim-atps=neutral
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c523e545e45so42827366b.2
        for <op-tee@lists.trustedfirmware.org>; Wed, 02 Dec 2026 02:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796205653; x=1796810453; darn=lists.trustedfirmware.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2bVOrgs5Zl4ucRESL16mlRsLil/eixeda0adubL6cMM=;
        b=lawoIxeBnMcLjWzr729WAhtQAFMwqkoZgL83hwfifk0B+KZK3hrTRpHETynRkj+OxE
         qZz+H/SVf3LRgK8iXfXuYtpLNoofENGy8HROiE/Cirfa0RAch+ZFHJJsuJM/xRHC0Kak
         DvGOFwrnTw/x9FdELxZ/tu/G+Ug8Io64rrGHCTHA7Hhi+72QkvH8Nrn3SQvR/+K5MfS7
         Jw06o4Kg24hbX7+4Z8kNdux1mWpMxApKODsY/PbbaA3Q4J/u9UBxGU/TraE+n5JyDjFt
         5w30QtrxtMZeaq9FROjk41YPChmHWkQ5woMdud8Bll4Z1K0PAH193zAnqNbzBxzxVhzU
         Gwgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205653; x=1796810453;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2bVOrgs5Zl4ucRESL16mlRsLil/eixeda0adubL6cMM=;
        b=N+ax69vSLYxxqjb8/NnxI4pxjQ6OthJ5ifHncVMHJELoG81b4Vsn3fr8O3pOMDrMdD
         Zc9MfMlDrTmextmLl4bt7DUMtTTukS6FInvzTyIec8nZ/XFKphNz3I0lFvsly/3oWJoJ
         VAQaAc17+iiV+4/nKHqyxErMuPC9jnYg39BgxImqFNaoYgTxFYXLwVOhDKfyL9UTfnEh
         ff3srV7ScKxEGsez1QrXFha4IsdhRHUuxsXE25yQ7YxCdUHdWDO8QORN5vhxZWDtbi2q
         I+qZMnYCYCJAy46AmOzJltOCtkVvdbIYaQx8M4jL1hIciV8R5JhBfsLc1YTjCzaNXK9u
         JAyA==
X-Forwarded-Encrypted: i=1; AL+hErHirEI7RKNAhuwUFWemEZ50LVMqAa6yYRKW22T3frI3EWS34CPfP2YFgrLA+oavezt6Wbb+r/U=@lists.trustedfirmware.org
X-Gm-Message-State: APuU4Z8f1zeJ7Z/BplL8bve58Is9MzRwuW2QUCqAjj1vOpwdq3ijeEfG
	KcHwZLn3UemmQgOegbxLB0l2dO/sFZwVrlbQcILdGTAreMOOYVI6/B9KI6Aw66zJtg==
X-Gm-Gg: AZFdTZfCjRxNhA7LZDz9MCsN0/VcfBcPryR+ixVjojbsPOxQzQhw68UFXQ132hqyMD9
	+S4+jlGvwmmjQgbfmRzGd/J211yy2uKXXV/tsAqmDKdZ0oqerBergU3iDVTHAvUMpBd/RQZ18PU
	xP/uJ+nptNl9gfQeUHj9nuLEgEPuvRBus21ntcBWxTZwkHQNML4x+QkTnCXaXdJlKBnrWt7+/4N
	ZB1klQC4NsW6Kvv+VqWg9+2wbdFuzeYOmXCqB7h3Ps4ZmKSKslnsDdyhObhxpLnpf3Ur+tAQy2j
	Lp3l1FPLvacL+P/08Mm2ayyNfuaTy7sh7nlaMBcq9joOKflxxZgmcVxtU+H/kL7BBeeRSRHXPuJ
	Z6MFpL0R9r5DPAB/NUOwlAQXtiR6AhgnpFzRfn3/bYMA2ceGbuFTw9ZUkY3XTf6JQ+tKCzLRXP7
	Dc48BFOnnVB4Jw6MUF991nmPlXslwwKNelal14ennK9fOKZ0oGuChCTYZiu2Q7nPzCsI/XahwKH
	W7YG1dBSssNz1kV7wvqi96Qd0SIpqc/Fc/6TVAGriC2o++Tyi1fh8OPlb2T+b/bjWfcFaHxgVMf
	ZEaXOIDi6UopkDyHaVd8DDqO7JpJdQ4tRpX5Ae6HE4nqtCAyM7cqJHpJsJR3c5PW0fx+cy1sWIq
	nb4Uf9t2utQA9BQgOxXU9
X-Received: by 2002:a17:906:da0e:b0:c46:a72:e0c3 with SMTP id a640c23a62f3a-c513a84dd04mr2658000566b.16.1796205651971;
        Wed, 02 Dec 2026 02:00:51 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef91efsm692933766b.14.2026.12.02.02.00.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:51 -0800 (PST)
Date: Wed, 2 Dec 2026 10:00:47 +0000
To: Sumit Garg <sumit.garg@kernel.org>
Subject: Re: [PATCH v3 8/8] optee: Add support for lendable-dma-pool
Message-ID: <aw_sT2Za4HvDFBDc@google.com>
References: <20261111110738.872947-1-vdonnefort@google.com>
 <20261111110738.872947-9-vdonnefort@google.com>
 <179578166371.172025.1170602724631713692.b4-review@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179578166371.172025.1170602724631713692.b4-review@b4>
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-2.60 / 15.00];
	BAYES_HAM(-3.00)[99.98%];
	SUSPICIOUS_RECIPS(1.50)[];
	DMARC_POLICY_ALLOW(-0.50)[google.com,reject];
	R_DKIM_ALLOW(-0.20)[google.com:s=20260707];
	R_SPF_ALLOW(-0.20)[+ip4:209.85.128.0/17:c];
	MIME_GOOD(-0.10)[text/plain];
	RWL_MAILSPIKE_GOOD(-0.10)[209.85.218.41:from];
	DKIM_TRACE(0.00)[google.com:+];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	ARC_NA(0.00)[];
	MISSING_XM_UA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[25];
	MIME_TRACE(0.00)[0:+];
	ASN(0.00)[asn:15169, ipnet:209.85.128.0/17, country:US];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[dt];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	DNSWL_BLOCKED(0.00)[34.34.182.0:received];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	NEURAL_HAM(-0.00)[-1.000];
	ALIAS_RESOLVED(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[google.com:dkim];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[209.85.218.41:from]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 158C543E40
X-Spamd-Bar: --
Message-ID-Hash: 42OIVPORYINSEDNOXTDLJBGKQ2DLJ2S3
X-Message-ID-Hash: 42OIVPORYINSEDNOXTDLJBGKQ2DLJ2S3
X-MailFrom: vdonnefort@google.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, mark.rutland@arm.com, robin.murphy@arm.com, hch@lst.de, ryan.roberts@arm.com, sudeep.holla@kernel.org, ardb@kernel.org, thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/42OIVPORYINSEDNOXTDLJBGKQ2DLJ2S3/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Vincent Donnefort via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Vincent Donnefort <vdonnefort@google.com>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 05:44:23PM +0530, Sumit Garg wrote:
> > When memory is lent to secure world, fatal CPU speculative reads can
> > still occur while it retains a cacheable mapping. Use the
> > lendable-dma-pool API to unmap pages before lending and restore them
> > upon reclaim.
> > 
> > Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
> 
> Thanks for all the rework, the OP-TEE changes looks good to me. FWIW:
> 
> Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
> 
> -Sumit
> 
> -- 
> Sumit Garg <sumit.garg@kernel.org>

Thank you for the review, the new approach looks better than what I had in the
v2.

-- 
Vincent
