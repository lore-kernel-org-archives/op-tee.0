Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06E9D606A322
	for <op-tee@archiver.kernel.org>; Thu,  3 Dec 2026 07:34:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=AwYn3XKg
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 60A324553B
	for <op-tee@archiver.kernel.org>; Thu,  3 Dec 2026 07:34:50 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=AwYn3XKg;
	dkim-atps=neutral
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 457F444EA1
	for <op-tee@lists.trustedfirmware.org>; Wed,  2 Dec 2026 21:04:31 +0000 (UTC)
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b9c51097e2so5559421b3a.1
        for <op-tee@lists.trustedfirmware.org>; Wed, 02 Dec 2026 13:04:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796245470; cv=none;
        d=google.com; s=arc-20260327;
        b=C1gBVGMKdnv2JrGiYzB+/7uC0TjX52/6La861LLqF4U6x2KxW9+WOOypXR7trtFTMO
         V902MV+My1W97qetMgJBquqtfQwjnGnw3jQMPL6ZZhIqpy2FUxs5ubLt9co8aLt7pCQV
         Ulq4n/OZ2ZIkCK7wQGHn9jr7m7/7oBtoa6zOW0Weil+4YZNXoUMAyRgzLNdQSxq/KvIp
         Y4XDApfN4xEYBKuDo7r7kf3E7IbsS2Wy7yrQQIha5ba//E1WMz7BIfreXK1Gde9vKI4P
         Y22EJdoVy6jLrFpCRja+ICm7f+NkQYULny8DMecU6mxhnsnaWdppWjWRhN1lHwD6L8Xv
         pmJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IMLxRGXu3w+/9GSWnnMrp200pn3E/CURWnJtjseoowY=;
        fh=247cPOr422f2AlabCj/r4LkEzwxhe0bMx2h+aJRQ+eo=;
        b=c6ATPNO0qkWeQxrs/eCx1GF/5HfjQ0SQRLWN6JwjYzp3bTmVRvwZJX6NAlLx6M1m0n
         1TF01h7TG+lnqU3qEtL/gh+cgfz+fn37gASkvIDqz6lIHbbVOC7JRm6QpzsSfIchfkSQ
         2SnVdg8Azv7FSoa4e9Coa/lFkouZ85BH/Tzu/7XtDK451+UhK1UJdNwl8gbgp3YO5V94
         k03FmQjluiRkLYBVfWDhAiKbnR2HC+z3Xcmm3zLfGTwHnwz9kQ46JorTqA7ID0C4uUGf
         +WgQHLKmFi1RjXBzz7b0fz8Ch769S6jhAaLFLVCg4oqN8VkVVCuKdJS7xsdBS8CpHSXi
         FcNw==;
        darn=lists.trustedfirmware.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796245470; x=1796850270; darn=lists.trustedfirmware.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IMLxRGXu3w+/9GSWnnMrp200pn3E/CURWnJtjseoowY=;
        b=AwYn3XKge/cBJymvG9Gh2bxbnzn+d0L5fBG39PTjFpEo2SZVEMDxqYDV8LFq3fxqyg
         AoARCWclbM6QW7L2H3RMo36Ksu4RYg6BdhiRl3/4WMbjiMDfF5kbKvN0pnJmCfp0HiVO
         EH1RYNvN0M7TRwt2wJQIRSWk5WZHw+NKE1PmoGgAOyzTPBO1u8B5/5dzcI3M0DGssP3e
         dlSz8ImQsrskngj5dIkHbfrmlLHqn34rV0jNZgSe3FbtuMPcxQIVjdLpjLttoUffG8jQ
         DA24149lhxE6jhu8uTWkVLUNwfk0kP6WWgwdwWpRrgqIhaRt8PgHk8ZX4nLgy7n/Jiy4
         vlLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245470; x=1796850270;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IMLxRGXu3w+/9GSWnnMrp200pn3E/CURWnJtjseoowY=;
        b=lC8hKfmcy0EXqU0XId8rOibNbZBVMkscmopEEQNok9YDfDQZ5qW/Ot/W6/Zboq8sRT
         17ouFwT+WZN61UMenz/C21OW+XkNAKg/8a7mkZRkYVemCY5Y+sfexp1t3jdPmWEQJa7s
         kxC7lmYFQnJKiOBgvjzdfH98/gz37SuhOt16FTkSrLZFAfcDPIoaw/xLuea7y3ShU8ua
         sYSMs27sDTGGeRhIUQPVZoyybDhwRH2MBoLtGW/FnReeES190PnjxoGWoUUx/7flX/Wb
         ASafiyENJYE9WCUKSrbf06TcnD6pEZQypGYAOcTrwCN+kSkcMaDr+OOEulEC5KuvVfcr
         EdjQ==
X-Forwarded-Encrypted: i=1; AL+hErGjkKqpR+eu9dMY2FnBNcz7vC8B1o4YqEekMZF7fzkYZLBWGLEuTsyi8ImBcXc5rIB387ZLJM0=@lists.trustedfirmware.org
X-Gm-Message-State: APuU4Z9Ni6pKgYT8bErYBRnhszGHN3PSiFkIh1MWqcZuwcU2j0fCoLkN
	1q0AuuyXQCPdXd41pc4Zo/HmKafx9En93BkuIGDIYGRu+9WuWNy6fQrJHWIUywZ6wVn9TJy0Pgq
	weTtcqi5i+X684c/3O1k9O/Yl3zDdAVKEIya2YclY
X-Gm-Gg: AZFdTZetjVCz73O8ObaZ7W9iFcrn2t2UhNv6JIsD4aVjYeaG+hkcKjkSdSOwMt8FBiT
	hFQuldfZau2IGmdTEdJbeMP1Gr+xJvWHZrlOIeqpqAnQLBgqVPJjqZEHXpUefv3uXc9CSEjgnR/
	fT0i1sP05EWgQmLb83OliThiRJCJygrNjUoJN9Hq4lbOSMss8pZD1UUECk59BdlEiOG8dJjzGOH
	maV4XWYIoK10sMdmys8oZFdIpDabP5F7jKDBpeYE8ygkoFZPrxVX69JVWIZ2D39+lITmglITRfr
	gEcp5iqZIKrBQWoVgT5URZaRO4h+Pcg8ew5rxs+u4RgMISvkYVbDe4M/wpXZTZHDVPX5WFP9t1e
	qWtkSpLJ82rEyJ03xg8bEmpWrLBehcDs5ZejJ9/L1/t7obs9AW3ykh618nyvXga4lNsAC
X-Received: by 2002:a05:6a20:7350:b0:3e2:86b6:9bed with SMTP id
 adf61e73a8af0-4014d75e099mr48330500637.57.1796245470203; Wed, 02 Dec 2026
 13:04:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124-late-2026-mmap_prepare-v2-0-0b0d99d655f9@kernel.org>
 <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
 <CAHC9VhSmBBCFSsG8jXm7fKfPEBLY+sSy4mca3-iwMK2H_Niq8w@mail.gmail.com>
 <axAEv-44Uw5tOsBE@gremlin> <20261202084730.7045b3b9b45fa43a89a9d3ca@linux-foundation.org>
In-Reply-To: <20261202084730.7045b3b9b45fa43a89a9d3ca@linux-foundation.org>
From: Paul Moore <paul@paul-moore.com>
Date: Wed, 2 Dec 2026 16:04:18 -0500
X-Gm-Features: Aa3M54o_59D150nMQnrEuYWTzuS8nrfe8JVzNZZqJrjeM4I5-JrZ3Is85RYs30c
Message-ID: <CAHC9VhQGnnoik9ZvD4mVcuvwCXg0pz-FCzP46Ado6bwoO3-i6g@mail.gmail.com>
Subject: Re: [PATCH v2 06/13] selinuxfs: convert mmap hooks to mmap_prepare
To: Andrew Morton <akpm@linux-foundation.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-3.50 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	SUSPICIOUS_RECIPS(1.50)[];
	ARC_ALLOW(-1.00)[google.com:s=arc-20260327:i=1];
	DMARC_POLICY_ALLOW(-0.50)[paul-moore.com,none];
	R_DKIM_ALLOW(-0.20)[paul-moore.com:s=google];
	R_SPF_ALLOW(-0.20)[+ip4:209.85.128.0/17];
	MIME_GOOD(-0.10)[text/plain];
	TAGGED_RCPT(0.00)[netdev];
	MIME_TRACE(0.00)[0:+];
	RWL_MAILSPIKE_POSSIBLE(0.00)[209.85.210.171:from];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_ONE(0.00)[1];
	ASN(0.00)[asn:15169, ipnet:209.85.128.0/17, country:US];
	RCVD_TLS_LAST(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	ALIAS_RESOLVED(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[kernel.org,suse.com,epam.com,linux.ibm.com,gmail.com,ellerman.id.au,microsoft.com,redhat.com,linux.alibaba.com,linux.intel.com,alien8.de,zytor.com,jms.id.au,codeconstruct.com.au,aspeedtech.com,broadcom.com,arndb.de,linuxfoundation.org,infradead.org,lunn.ch,davemloft.net,lists.xenproject.org,vger.kernel.org,lists.ozlabs.org,lists.linux.dev,lists.infradead.org,lists.trustedfirmware.org,kvack.org];
	MISSING_XM_UA(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	DNSWL_BLOCKED(0.00)[209.85.210.171:from];
	RCPT_COUNT_GT_50(0.00)[62];
	DKIM_TRACE(0.00)[paul-moore.com:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 457F444EA1
X-Spamd-Bar: ---
X-MailFrom: paul@paul-moore.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0
Message-ID-Hash: F2GV4BRUASLEYOCQPFZ4SID3YGZHNQF7
X-Message-ID-Hash: F2GV4BRUASLEYOCQPFZ4SID3YGZHNQF7
X-Mailman-Approved-At: Thu, 03 Dec 2026 07:34:47 +0000
CC: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Juergen Gross <jgross@suse.com>, Stefano Stabellini <sstabellini@kernel.org>, Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>, "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Jarkko Sakkinen <jarkko@kernel.org>, Dave Hansen <dave.hansen@linux.intel.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, Jan Kara <jack@suse.com>, Stephen Smalley <stephen.smalley.
 work@gmail.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, Scott Branden <scott.branden@broadcom.com>, Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Arnd Bergmann <arnd@arndb.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Richard Cochran <richardcochran@gmail.com>, David Woodhouse <dwmw2@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, xen-devel@lists.xenproject.org, linux-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org, 
 linux-hyperv@vger.kernel.org, virtualization@lists.linux.dev, linux-sgx@vger.kernel.org, selinux@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org, netdev@vger.kernel.org, linux-mm@kvack.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/F2GV4BRUASLEYOCQPFZ4SID3YGZHNQF7/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 11:47=E2=80=AFAM Andrew Morton <akpm@linux-foundatio=
n.org> wrote:
> On Wed, 2 Dec 2026 11:45:40 +0000 "Lorenzo Stoakes (ARM)" <ljs@kernel.org=
> wrote:
> > On Tue, Dec 01, 2026 at 10:53:18PM -0500, Paul Moore wrote:
> > > On Tue, Nov 24, 2026 at 9:04=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@ke=
rnel.org> wrote:
> > > >
> > > > Move from the deprecated mmap hook to the new mmap_prepare hook for=
 the
> > > > policy and status files.
> > > >
> > > > The policy file only sets VMA flags and operations. The status file=
 remaps
> > > > a single page, so use the PFN remap mmap action to do so.
> > > >
> > > > Acked-by: Paul Moore <paul@paul-moore.com>
> > > > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > > > ---
> > > >  security/selinux/selinuxfs.c | 24 +++++++++++-------------
> > > >  1 file changed, 11 insertions(+), 13 deletions(-)
> > >
> > > Similar to the vma_flags_t patch, I didn't see this get picked up so =
I
> > > just merged it into the selinux/dev branch.  If you are merging this
> > > via another route let me know so I can drop it.
> >
> > Andrew's taken it, but I guess similar to vma_flags_t stuff he can drop=
 it so
> > you can keep this in your tree?
> >
> > Andrew?
>
> Yep, I've dropped "selinux: convert VMA flag tests to use vma_flags_t"
> and "selinuxfs: convert mmap hooks to mmap_prepare" "because it was
> merged into selinux/dev".
>
> - assumes that the patches weren't dependent on other things in that
>   series
>
> - assumes that Paul doesn't lose the patch ;) Not a very trusting
>   soul, sorry.
>
> Traditionally when this happens I hang on to the mm.git copy until brooni=
e
> says "duplicate!", just to make sure it's safe.  I'll come up with a
> less disruptive way of doing this check-it-didnt-get-lost thing.

I'm sure Andrew sent an email when he merged the patches into his
tree, but I didn't see any comments in the patchwork series saying
they had been picked up so I merged them last night while trying to
make a dent in the review backlog.  My apologies for the confusion.

Regardless, both are now in the selinux/dev branch and will be sent up
to Linus during the next merge window.  Please note the small tweak to
the selinuxfs/mmap patch's subject line.

7826de2fcd50 selinux: convert selinuxfs mmap hooks to mmap_prepare
cae5ac463902 selinux: convert VMA flag tests to use vma_flags_t

--=20
paul-moore.com
