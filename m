Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2202C606A31C
	for <op-tee@archiver.kernel.org>; Mon,  7 Dec 2026 21:52:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=rMypQ5PF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fOEGX/sY
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 7E6DA45512
	for <op-tee@archiver.kernel.org>; Mon,  7 Dec 2026 21:52:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1796680352;
	bh=eAzacpZRIKJvqEeaLk1t4PzqsKGc8RRHXdZjBcX4a1M=;
	h=Date:To:Subject:References:In-Reply-To:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=rMypQ5PFHxAtCT7df0v9842xwfuCLLoIbT4S005qcREZwrTN0wxR+GWusdqy09Ufx
	 DrvnCv7NFgSPZrd51MsH5jTBOcXkXOsykNEITK4XlzTnMH4Sc/QPZ38wJKx/yZxDDJ
	 JAXvAWseU8yhNQ2A/V/jMV4897giEyaUK7MOOHcTO8cI3suU5kj8xRhKbfqdIAMU4s
	 Z8L8cjnQhbLjDLYmET7kbYYhocLpmQ1Ue8LhiB46oDRZ1XqH14FWoCZ4a+WEq9DvQD
	 2086UGRqNutkJb9HD6f43qT9/Z4JRnSa+rvcJDIYQCHZ02c2Mgp1FTRFep1Q4SQ3bX
	 ab/bQQNc5r5fA==
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id CB9594439F
	for <op-tee@lists.trustedfirmware.org>; Mon,  7 Dec 2026 21:52:27 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fOEGX/sY;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 33B0361EAA;
	Mon,  7 Dec 2026 21:52:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 993261F00936;
	Mon,  7 Dec 2026 21:52:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680346;
	bh=1PNqF9FmWo/tZ1YqWv4lC2Jg3GfBa1VInVvm8jA6Wts=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fOEGX/sYGPzMo8WiluxuKb2P8pW/RCaY+L45LA4cT7EaLZXe9koLE5N8S3zGNQX/g
	 BDQs8uh4by57h07IpudJxoEav96DYbNqT2UAzwG/3bt2KaxtIAVzwLDtLkptBEAJa/
	 zCiPNuo8+k1TbUmPLiKvsks5gt3X8rGbfij5wTs6jaEmkcXCi3RQUEGLodFEHjEZtD
	 lyWKzvPSyyexmVVlRcmI98JdC6h68MmPhLCGfZrCpbUEait3yU2Prz57lotdDxExu1
	 Tk4L9WW34CqOZhtvz+aGiQYid2Qk4C552qoRBA/Fo0QPT4CEXNbKNOyci42osUCJKg
	 nOfVNgrJAUIhg==
Date: Mon, 7 Dec 2026 15:52:25 -0600
To: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Subject: Re: [PATCH v23 1/6] dt-bindings: remoteproc: st,stm32-rproc: Add
 st,rproc-tee
Message-ID: <179668034474.3434112.18068057313752856671.robh@kernel.org>
References: <20261202-rproc_tee_v23-b4-v23-0-bac8e36eb405@foss.st.com>
 <20261202-rproc_tee_v23-b4-v23-1-bac8e36eb405@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-rproc_tee_v23-b4-v23-1-bac8e36eb405@foss.st.com>
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-2.38 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	SUSPICIOUS_RECIPS(1.50)[];
	MID_CONTAINS_FROM(1.00)[];
	DWL_DNSWL_LOW(-1.00)[kernel.org:dkim];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	RCVD_IN_DNSWL_MED(-0.20)[172.105.4.254:from];
	MIME_GOOD(-0.10)[text/plain];
	BAD_REP_POLICIES(0.10)[];
	BAYES_SPAM(0.02)[50.89%];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[16];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	R_SPF_ALLOW(0.00)[+ip4:172.105.4.254];
	DNSWL_BLOCKED(0.00)[100.103.45.18:received];
	FREEMAIL_CC(0.00)[vger.kernel.org,kernel.org,gmail.com,pengutronix.de,lists.trustedfirmware.org,st-md-mailman.stormreply.com,linaro.org,foss.st.com,lists.infradead.org];
	MISSING_XM_UA(0.00)[];
	ASN(0.00)[asn:63949, ipnet:172.105.0.0/19, country:SG];
	ALIAS_RESOLVED(0.00)[];
	TAGGED_RCPT(0.00)[dt];
	DKIM_TRACE(0.00)[kernel.org:+];
	NEURAL_HAM(-0.00)[-1.000];
	DMARC_POLICY_ALLOW(0.00)[kernel.org,quarantine];
	FROM_HAS_DN(0.00)[]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: CB9594439F
X-Spamd-Bar: --
Message-ID-Hash: M6NXKMY7L63KOAZGN4DDU5VP6PKK7CRE
X-Message-ID-Hash: M6NXKMY7L63KOAZGN4DDU5VP6PKK7CRE
X-MailFrom: robh@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, Philipp Zabel <p.zabel@pengutronix.de>, op-tee@lists.trustedfirmware.org, Jens Wiklander <jenswi@kernel.org>, linux-kernel@vger.kernel.org, linux-remoteproc@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, Mathieu Poirier <mathieu.poirier@linaro.org>, Alexandre Torgue <alexandre.torgue@foss.st.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Fabien Dessenne <fabien.dessenne@foss.st.com>, linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/M6NXKMY7L63KOAZGN4DDU5VP6PKK7CRE/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: "Rob Herring (Arm) via OP-TEE" <op-tee@lists.trustedfirmware.org>
Reply-To: "Rob Herring (Arm)" <robh@kernel.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 02 Dec 2026 15:48:17 +0100, Arnaud Pouliquen wrote:
> An STM32 remote processor can be controlled in two ways, depending on
> how the secure firmware partitions the system:
> - by the non-secure world, which loads the firmware and drives the MCU
>   reset and hold-boot controls directly (existing binding);
> - by the secure firmware (OP-TEE), which authenticates and loads the
>   firmware and owns the MCU reset and hold-boot controls. These are then
>   not accessible from the non-secure world.
> 
> This ownership is defined per remote processor by the secure firmware
> configuration: the same STM32MP15 can run either configuration depending
> on the secure services.
> 
> Add st,rproc-tee, a reference to the OP-TEE node plus the identifier of
> the remote processor in the secure firmware. When it is present, resets,
> hold boot and the TrustZone syscon must not be described.
> Existing DTS without st,rproc-tee are unaffected: resets stays required
> for them.
> 
> Signed-off-by: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
> ---
> Changes in v23:
> - st,rproc-tee now references the linaro,optee-tz node instead of a
>   dedicated TA node; remoteproc-tee.yaml (v22 1/7) is dropped.
> - Rework st,rproc-tee description to describe the secure firmware
>   ownership.
> - Forbid st,syscfg-tz when st,rproc-tee is present.
> - Example: drop the firmware node and optional syscon properties, use
>   4-space indentation.
> - v22: https://lore.kernel.org/all/20260414152904.1679724-3-arnaud.pouliquen@foss.st.com/
> 
> Changes in v22:
> - New patch: the st,stm32mp1-m4-tee compatible (v21) is replaced by the
>   st,rproc-tee property referencing the OP-TEE remoteproc service.
> ---
>  .../bindings/remoteproc/st,stm32-rproc.yaml        | 50 ++++++++++++++++++----
>  1 file changed, 41 insertions(+), 9 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

