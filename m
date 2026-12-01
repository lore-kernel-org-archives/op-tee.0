Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40DCF606A31A
	for <op-tee@archiver.kernel.org>; Tue,  1 Dec 2026 18:13:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=ucMcJTZ6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=guo/3wCQ
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 89D8B45523
	for <op-tee@archiver.kernel.org>; Tue,  1 Dec 2026 18:13:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1796148824;
	bh=djZyIZNR96/Sul4MhGTnbY/TF+sHv0uhOYeeFGprJRc=;
	h=Date:To:Subject:References:In-Reply-To:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=ucMcJTZ6GBNRTe0tafh/B0YKsaUKoZyn8nab93JSjf0l0xkayTgHJqWvzX8STpsbf
	 VAUrMk4+IdsgCMADBBSGBxqTaE1ugWbdIp2/bt5HmA/+ria+j8YWlOvdtzFY8OwVoz
	 eEA8HLFLJucris00ISDf16XNWxtMu/XjkHxNoFqI88HRMagaVSKeIthMfD8psZQ5hy
	 0v7KigCVBheRsdyxz2VNdd++U5My1QhKT8l0Tc2RDhCp7cWalDxpOYG2eaX42jsT1f
	 OABbXSjRSzXutKmJXBiv9GP9qlS+PRZ1jeHT6fdqfHVMdnyyQ9uRyB7Gjt/YqpuRYp
	 crMJcX++W14HQ==
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by lists.trustedfirmware.org (Postfix) with UTF8SMTPS id A7381454ED
	for <op-tee@lists.trustedfirmware.org>; Tue,  1 Dec 2026 18:13:38 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=guo/3wCQ;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id E184B43D00;
	Tue,  1 Dec 2026 18:13:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id DDD561F000C1;
	Tue,  1 Dec 2026 18:13:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796148817;
	bh=BamQN0Ehqf+6AnxhkEeUne8fJ47Ez8kHC6lXRvcbLr0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=guo/3wCQ/BPk1tc852HvoPn7ollxau7pVKG9sKlYPHhWi067VFnRWQ5Rm2RhnJG8o
	 enONB9C/+AsG9jYjhXsULodBpdWp8tkiEHtsV8CzIMXrfpr635vTWxKI0kJDYa0xrE
	 7+ci6AlXQvsrzbkyC+SRpXH1DN3IIPZHwZKInM1zeGyySw+oobwyvGBs/wbgwhrsOq
	 LSMtNeq0Y6OOQWaIUts5TCIIAf6NvipGi8ro9ShBgoorLLwH/haTHGvX7+75M6w5PS
	 s9mHbmyGv/M18nz6wzbaZ0D0cXKl36YBhfmzdZ/JXwMx+OV2Y4t4+8QMSqrJrRp65R
	 YLQQFSQFUKiEQ==
Date: Tue, 1 Dec 2026 20:13:33 +0200
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Subject: Re: [PATCH v5 0/3] Add TPM support via Qualcomm TEE TPM TA
Message-ID: <aw8OTXExfMRw3xPs@kernel.org>
References: <20261120-tpm_qcom_driver-v5-0-3d9321ace107@oss.qualcomm.com>
 <9823faad-5ead-4a20-aa30-d887b2b6cc63@oss.qualcomm.com>
 <aw2nAsAvYvMolv3X@kernel.org>
 <6a053fc8-d646-418c-b885-23876b617921@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6a053fc8-d646-418c-b885-23876b617921@oss.qualcomm.com>
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-7.04 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	BAYES_HAM(-2.94)[99.76%];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	R_SPF_ALLOW(-0.20)[+ip4:172.234.252.31];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	RCVD_IN_DNSWL_LOW(-0.10)[172.234.252.31:from];
	MIME_GOOD(-0.10)[text/plain];
	DWL_DNSWL_BLOCKED(0.00)[kernel.org:dkim];
	TO_DN_SOME(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ASN(0.00)[asn:63949, ipnet:172.234.224.0/19, country:SG];
	MISSING_XM_UA(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[kernel.org,vger.kernel.org,lists.trustedfirmware.org,ziepe.ca,gmx.de,oss.qualcomm.com];
	RCPT_COUNT_SEVEN(0.00)[10];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_LAST(0.00)[];
	DKIM_TRACE(0.00)[kernel.org:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: A7381454ED
X-Spamd-Bar: -------
Message-ID-Hash: DGHNG6RGM6VRG3HDAN5I77W3DKQY3W42
X-Message-ID-Hash: DGHNG6RGM6VRG3HDAN5I77W3DKQY3W42
X-MailFrom: jarkko@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Jens Wiklander <jenswi@kernel.org>, linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, linux-integrity@vger.kernel.org, Jason Gunthorpe <jgg@ziepe.ca>, Sumit Garg <sumit.garg@kernel.org>, Peter Huewe <peterhuewe@gmx.de>, Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/DGHNG6RGM6VRG3HDAN5I77W3DKQY3W42/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Jarkko Sakkinen via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Jarkko Sakkinen <jarkko@kernel.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 10:45:18AM +0530, Kuldeep Singh wrote:
> >> Hi Jens,
> >> FYI, The dependent series[1] and this series both are now in ready to
> >> pick state.
> >>
> >> [1]
> >> https://lore.kernel.org/lkml/20261105-qcom_uefisecapp_migrate_qcomtee-v6-0-c7d68ce05c51@oss.qualcomm.com/
> >>
> >> -- 
> >> Regards
> >> Kuldeep
> >>
> > 
> > I thought that I ack these and they get pulled through tee tree? Not
> > sure what is expected but this looks TEE patch dominated.
> 
> Hi Jarkko,
> Yes, you R-b'ed series[1] and this is expected to be picked from TEE
> tree due to the dependencies. Likewise you highlighted in older
> thread[2] too.
> 
> Jens will be able to collect your R-b tags while picking the series as
> b4 will auto populate it. If needed I can send next rev with tags added.
> 
> [1] https://lore.kernel.org/all/awBEwJf3CIjTvtid@kernel.org/
> [2] https://lore.kernel.org/all/athuhfkfGPZp_YXT@kernel.org/

OK, just sanity checking :-) Great.

> 
> -- 
> Regards
> Kuldeep
> 

Br, Jarkko
