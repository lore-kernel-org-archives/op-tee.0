Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A495606A33C
	for <op-tee@archiver.kernel.org>; Wed,  2 Dec 2026 08:10:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=Scm69Hy9
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id CBDA745530
	for <op-tee@archiver.kernel.org>; Wed,  2 Dec 2026 08:10:02 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=Scm69Hy9;
	dkim-atps=neutral
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id C50064388C
	for <op-tee@lists.trustedfirmware.org>; Wed,  2 Dec 2026 03:53:30 +0000 (UTC)
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b3a42a4bcdso5114319a91.0
        for <op-tee@lists.trustedfirmware.org>; Tue, 01 Dec 2026 19:53:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796183610; cv=none;
        d=google.com; s=arc-20260327;
        b=dxPNYFUR0Rc7rMvg6iADnU+AllgumqswmIVAhEhc9RgytBxfzFJme93Tq+hwgpjxPA
         FkgGvmRlDL6OEBDhMpEjWq3KimYllYeFu8hvM/EXuZ5UhRrQNIFY9naFVwnyYIcuFN2n
         OsgxB8xyAEVYsPcczVXTSZ1cBlLFzrmSoPRENGhjWzdwy0keT9mLRxbE2eLtIgicFUpX
         iEzOVu+ITB5m3Y6uBxInd/fFmA6rINu6NPretUj36kCEwJ197aDvowRKc6itLC/LrjhZ
         zS/4mXz1WvE8/qiZLUEAM/5MljJtmaxWwsHr7IjRX+J5x4AGWKL6TWgui1F8Ua1EsRAB
         rYQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        fh=XEAuBBCaSqqFqC0m5zpQgt/VjNYkgrglbB3AiNBma/A=;
        b=SSCM+pNXFNJZcg29VAPN+tRAzgZk37WqrL6bjRLxv1bzmMIEgUlT2wxRtCh3Z3soe8
         h6njINraQS+XYaZUn9TGvDTTEm1b9r2aSNifsvGtiTZzy8L2Cwtn00GvvZTE/au1jnGk
         QCmreNf6pEG5fLrN9ZII9F+FK7JxHIqHiv5LrPzOlXIT7RRV74bgvDSEHU0qMuDHRxQF
         jYlMtXToyZ5hoeMHl5E+DaIEQGTY1hJIvVLq6E2VitZFHafjFjV6Q/Um1VjtNhJMzm0p
         15LSvbs7lSQVYr4ZfHronid8AFsAhlkJ1ZH2s5RTCU0Q6y62O/Ku5KDhEcXx5IGoE/JU
         /z7Q==;
        darn=lists.trustedfirmware.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796183610; x=1796788410; darn=lists.trustedfirmware.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        b=Scm69Hy9vGsdG/XSad05TT+B5D6SrNHRxT2hq6iMtlbMf3cGB/wQNGUVwOkqrFJQVE
         56lCW9SfpsIRu8aZxJvE6iVXq/FqWVj4Opa3RoqFpXWzs93XeV8hleWnyWLlmiafg4BX
         7laM3BjqjIC9LRf6T6BlL3q2ztc1cPWoylehOilderzaVIHaoYgKm/bC+xd7WEqsfE1V
         mzbWJeDbwX/QwAlhBk2Ug/ephjd8MD/kN9Lyr3Oj0dJnK1an3y2KlqdJxFuuiLNjC7Zc
         9swhkE3Ngf8KtAjKAdc6zpVHXf7EhSlzUTpM8HR4qA+nIbo2EE0lU6/0kfo6IHU1b/Qx
         Xdcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183610; x=1796788410;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        b=lV3IuRsKpwZIGPFjmxnVKgctDW8aNxzh00DT5YGurOLRwhLRPuTOfYAa3p7OYUTYkB
         eT8ll2ReGhb+Ot/vg+E4grlp/vDhPR/pRC7L6Ashaouws1qiCMz4Lhr9yt3EHis406Hh
         snE9NIraUjrWCA8siWvIadqau6gz2zntB8SJDY2lChxCKRaPraoltMuvggGQ8Zr8mZ7i
         O6o29v/JTZI1URIeQP61TeYR2YCz8Qj7PHF/zDICoI2L1NSGtiXRnHwMCRwn/qZqp5ZP
         k4BwlqOw3YpPtu5QU64KbLzQutA65pp/yC4flRIu9IQu+g7ciMMzaOUiayPAyv647i1l
         J8Cw==
X-Forwarded-Encrypted: i=1; AL+hErFCcNCP+plNL9/Xg1gJayfQRZz60T+QRKiXWhvISxU4kW05979IcUupS8EOyJ6qXYMPTf+UYbo=@lists.trustedfirmware.org
X-Gm-Message-State: APuU4Z9AOS6e/36iOCWkZ0I8goH9L74ly8Ad+q7ClDDEcNA7kAcm1iVm
	hdMYz3SCbhERRTeFv0cVIR2T+dPyQ0TUGapxDQoDfy2YOuB6nMgixy0mfsxvTmtYFPswGfDeQ2z
	D6BynAV+G9nH8F0hyCW5pQXnewgQDJBPFVfSd2yXS
X-Gm-Gg: AZFdTZfBXBj2advHTNZbrdn4gZWOyyBJrh8tEBfxmEoyoyERaKz7lysUnuCG2KhetdO
	SAjdsFIijrkOuY6xpgiulK/TSYOE7/iKQ5XjACWomeWAiEK5Npvdpn/vMQaj+1SHu6Ajak8ZIFZ
	L4kSR+gJ6zVGPobjuwd9hEst1LXoPY9QhsuC54hPRGbM/lQEts9kt8Kwrfa5yX4arne/5PQnE8l
	KYEvwMwqiAt/gV1alt29lXvOl8SkNdIQV46qpPMFIHSrPzVUoqaC9FO4dJVzkWMDj6kQIBo8mFs
	6xjgaTnDShTnBdQwf1AVDZyxWYLU3UiWh9dItdFw0zsg5p4ElykqVb9NhskOrPdrXp8//ZCSmmk
	cUz4g1B7Zxu6+2q+ENf49Ig+rRQvTXQT6yJMmVadZb3JEhTHFL61b3yilkVaXIv5LaPtj
X-Received: by 2002:a17:90b:1644:b0:3b0:ae41:2711 with SMTP id
 98e67ed59e1d1-3b41c911824mr38227005a91.24.1796183609731; Tue, 01 Dec 2026
 19:53:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124-late-2026-mmap_prepare-v2-0-0b0d99d655f9@kernel.org> <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
In-Reply-To: <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 1 Dec 2026 22:53:18 -0500
X-Gm-Features: Aa3M54qXNLa11mW5-PL34ooS1lFeTy3AYUCTJ0H2BEELNWwT3VEgSOopmIOJVkY
Message-ID: <CAHC9VhSmBBCFSsG8jXm7fKfPEBLY+sSy4mca3-iwMK2H_Niq8w@mail.gmail.com>
Subject: Re: [PATCH v2 06/13] selinuxfs: convert mmap hooks to mmap_prepare
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-3.60 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	SUSPICIOUS_RECIPS(1.50)[];
	ARC_ALLOW(-1.00)[google.com:s=arc-20260327:i=1];
	DMARC_POLICY_ALLOW(-0.50)[paul-moore.com,none];
	R_SPF_ALLOW(-0.20)[+ip4:209.85.128.0/17];
	R_DKIM_ALLOW(-0.20)[paul-moore.com:s=google];
	MIME_GOOD(-0.10)[text/plain];
	RWL_MAILSPIKE_GOOD(-0.10)[209.85.216.49:from];
	RCVD_COUNT_ONE(0.00)[1];
	MISSING_XM_UA(0.00)[];
	TAGGED_RCPT(0.00)[netdev];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ASN(0.00)[asn:15169, ipnet:209.85.128.0/17, country:US];
	RCVD_TLS_LAST(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[linux-foundation.org,suse.com,kernel.org,epam.com,linux.ibm.com,gmail.com,ellerman.id.au,microsoft.com,redhat.com,linux.alibaba.com,linux.intel.com,alien8.de,zytor.com,jms.id.au,codeconstruct.com.au,aspeedtech.com,broadcom.com,arndb.de,linuxfoundation.org,infradead.org,lunn.ch,davemloft.net,lists.xenproject.org,vger.kernel.org,lists.ozlabs.org,lists.linux.dev,lists.infradead.org,lists.trustedfirmware.org,kvack.org];
	RCVD_IN_DNSWL_NONE(0.00)[209.85.216.49:from];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCPT_COUNT_GT_50(0.00)[62];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	ALIAS_RESOLVED(0.00)[];
	DKIM_TRACE(0.00)[paul-moore.com:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: C50064388C
X-Spamd-Bar: ---
X-MailFrom: paul@paul-moore.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0
Message-ID-Hash: 7OFJ5V5V5D23I5HCETS6O4PIHITSLTFM
X-Message-ID-Hash: 7OFJ5V5V5D23I5HCETS6O4PIHITSLTFM
X-Mailman-Approved-At: Wed, 02 Dec 2026 08:09:58 +0000
CC: Andrew Morton <akpm@linux-foundation.org>, Juergen Gross <jgross@suse.com>, Stefano Stabellini <sstabellini@kernel.org>, Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>, "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Jarkko Sakkinen <jarkko@kernel.org>, Dave Hansen <dave.hansen@linux.intel.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, Jan Kara <jack@suse.com>, Stephen Smalley <stephen.smalley
 .work@gmail.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, Scott Branden <scott.branden@broadcom.com>, Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Arnd Bergmann <arnd@arndb.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Richard Cochran <richardcochran@gmail.com>, David Woodhouse <dwmw2@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, xen-devel@lists.xenproject.org, linux-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org,
  linux-hyperv@vger.kernel.org, virtualization@lists.linux.dev, linux-sgx@vger.kernel.org, selinux@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org, netdev@vger.kernel.org, linux-mm@kvack.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/7OFJ5V5V5D23I5HCETS6O4PIHITSLTFM/>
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

On Tue, Nov 24, 2026 at 9:04=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> Move from the deprecated mmap hook to the new mmap_prepare hook for the
> policy and status files.
>
> The policy file only sets VMA flags and operations. The status file remap=
s
> a single page, so use the PFN remap mmap action to do so.
>
> Acked-by: Paul Moore <paul@paul-moore.com>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  security/selinux/selinuxfs.c | 24 +++++++++++-------------
>  1 file changed, 11 insertions(+), 13 deletions(-)

Similar to the vma_flags_t patch, I didn't see this get picked up so I
just merged it into the selinux/dev branch.  If you are merging this
via another route let me know so I can drop it.

--=20
paul-moore.com
