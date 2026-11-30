Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30BC2606A327
	for <op-tee@archiver.kernel.org>; Mon, 30 Nov 2026 16:40:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=F5cqu4BK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jc/SVbPi
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 8F0FB454FF
	for <op-tee@archiver.kernel.org>; Mon, 30 Nov 2026 16:40:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1796056843;
	bh=7XhiFgxq0YvwKhjF2bl0KDb610T8wvwrA7zVFPoLgkw=;
	h=Date:To:Subject:References:In-Reply-To:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=F5cqu4BKc/FLAgCXXT5bbrA8Gh5JmY3CecqHjbAPCmeN5zdD+00dqPfrRiFiYvw82
	 PLSNQgJN5dcSB0oZvsLZ9KsLfOIOOXbpS9Pvx9XKFJu8NKWd0E9qDStCsa/XLO0+e8
	 T5yYFxFV8ROAcazkgq6rNl5N66gujiE86P8Ve/ZMTe7MurJNo2YGWZiNXlN13U3CmO
	 5U8bQhHTZa/7kP3JV+zgxK3fRU1HcFr0gTU/Do1+x2GvOOTIhmLCHrothgQe+LHALN
	 vna6GVaHzJeDru9PrC8sLhrGk7iiSDmO921Kuha0XLFgZfu8ecKIkEWDYpPQlPIPwm
	 R67hOB1YyPXJg==
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by lists.trustedfirmware.org (Postfix) with UTF8SMTPS id 1B1584546B
	for <op-tee@lists.trustedfirmware.org>; Mon, 30 Nov 2026 16:40:39 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jc/SVbPi;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 64397402B9;
	Mon, 30 Nov 2026 16:40:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id BC9221F00896;
	Mon, 30 Nov 2026 16:40:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796056838;
	bh=bqcurmT7Njpn4NqvCCJeYvuhQBN4DPxP59qEulScvzU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Jc/SVbPi7PGtDbMbvI+M5+R8lez5J/lVAmWALSGBAzKRPkoo7VBauDew08kt/WykK
	 5y6AW/ZfLR8m5JaQ28u9oFMXSgwO2r5Fnkkk5+bgxUG20K8p7W+US5rNH6NuSaY5/d
	 1hLEgGPIG7QX2HkQ6+kUJFrBbdiIdVAqXtuEetRc8la1ZQH5fz0oZRrF7HmBw+YEC9
	 WU6Az97SHBuRxXkB0Fo1pxCmg1/1IHV4w1VDsfxUQIsjQbnm165jpBhqUuJWpI3CuG
	 pDRSRvRf0+n4PnIcGRFwDTBkY4qgb0dif1paQJ3Ws8lxk9Qab+X4mdnMG7uIj/y7Sn
	 z+JlLOHBj98QA==
Date: Mon, 30 Nov 2026 18:40:34 +0200
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Subject: Re: [PATCH v5 0/3] Add TPM support via Qualcomm TEE TPM TA
Message-ID: <aw2nAsAvYvMolv3X@kernel.org>
References: <20261120-tpm_qcom_driver-v5-0-3d9321ace107@oss.qualcomm.com>
 <9823faad-5ead-4a20-aa30-d887b2b6cc63@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9823faad-5ead-4a20-aa30-d887b2b6cc63@oss.qualcomm.com>
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-9.70 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[kernel.org:dkim];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	R_SPF_ALLOW(-0.20)[+ip4:172.234.252.31];
	RCVD_IN_DNSWL_MED(-0.20)[172.234.252.31:from];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	MIME_GOOD(-0.10)[text/plain];
	TO_DN_SOME(0.00)[];
	ASN(0.00)[asn:63949, ipnet:172.234.224.0/19, country:SG];
	MIME_TRACE(0.00)[0:+];
	MISSING_XM_UA(0.00)[];
	ARC_NA(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[kernel.org,vger.kernel.org,lists.trustedfirmware.org,ziepe.ca,gmx.de,oss.qualcomm.com];
	RCPT_COUNT_SEVEN(0.00)[10];
	RCVD_COUNT_TWO(0.00)[2];
	DNSWL_BLOCKED(0.00)[100.103.45.18:received];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	DKIM_TRACE(0.00)[kernel.org:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 1B1584546B
X-Spamd-Bar: ---------
Message-ID-Hash: 2DIT66DDJXFZWTZKXQ2KSMIV34IZ4SNI
X-Message-ID-Hash: 2DIT66DDJXFZWTZKXQ2KSMIV34IZ4SNI
X-MailFrom: jarkko@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Jens Wiklander <jenswi@kernel.org>, linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, linux-integrity@vger.kernel.org, Jason Gunthorpe <jgg@ziepe.ca>, Sumit Garg <sumit.garg@kernel.org>, Peter Huewe <peterhuewe@gmx.de>, Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/2DIT66DDJXFZWTZKXQ2KSMIV34IZ4SNI/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Jarkko Sakkinen via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Jarkko Sakkinen <jarkko@kernel.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 12:32:14PM +0530, Kuldeep Singh wrote:
> On 20-11-2026 16:23, Kuldeep Singh wrote:
> > Qualcomm platforms with a discrete TPM (dTPM) talked to it directly over
> > a non-secure SPI channel from the kernel. Arm's Base Boot Security
> > Requirements (BBSR) v1.4 require that access to go through TrustZone
> > instead, so on affected Qualcomm platforms the TPM 2.0 instance is now
> > fronted by a Trusted Application (TA) running inside Qualcomm's Trusted
> > Execution Environment (QTEE), which talks to the dTPM (or implements an
> > fTPM) on the kernel's behalf.
> > 
> > This series adds a kernel driver for that TA, built on the QCOMTEE
> > object-IPC transport (drivers/tee/qcomtee/) already used to reach other
> > QTEE services.
> > 
> > This patch series functionally depends on below(first 5 changes specially)
> > for qtee service discovery.
> > - https://lore.kernel.org/lkml/20261105-qcom_uefisecapp_migrate_qcomtee-v6-0-c7d68ce05c51@oss.qualcomm.com/
> > 
> > Tested on Glymur-crd target with tpm2-tools utility.
> > 
> > Validations:
> > - Get capabilities
> > - Random number generator
> > - RSA key creation, encryption and decryption.
> > 
> > Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
> 
> Hi Jens,
> FYI, The dependent series[1] and this series both are now in ready to
> pick state.
> 
> [1]
> https://lore.kernel.org/lkml/20261105-qcom_uefisecapp_migrate_qcomtee-v6-0-c7d68ce05c51@oss.qualcomm.com/
> 
> -- 
> Regards
> Kuldeep
> 

I thought that I ack these and they get pulled through tee tree? Not
sure what is expected but this looks TEE patch dominated.


Anyway for those that don't have my R-by:

	Acked-by: Jarkko Sakkinen <jarkko@kernel.org>

Br, Jarkko
