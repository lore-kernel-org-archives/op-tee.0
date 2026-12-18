Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0736606A32E
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 11:04:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=PUnQGZy9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TTeGxBF3
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 09F095039D
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 11:04:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1797591859;
	bh=4eJJtElWIAMRkN49ncJRlwtKMemcfJqA3PhLvLaQuFI=;
	h=Subject:To:In-Reply-To:References:Date:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=PUnQGZy9dJBs3g326ARrotIb3yptYjtUp8RjaLYeOZusciGyJgmVixdx3LdlthmFn
	 nXInA1+bCg+gXLGM0r+bhvTCCS5vAlpd3sqUDL4FxFcg7a4AgYSEU5MmFgj7U2S5n3
	 84V1KcJyXj1SMvNP2+MTy1Nfu35wskq8x7eDwQ256aIIeAMVJ+UmFDURFr+aJ7cIM3
	 9gmCoPwqjaWhN5hPM0ojCg1SWzMgFdhowScIn55Gqt3jnHRv/GpYMrlTnn7waNxuZo
	 J52lhB6/FYtNH6Lp+nx4Ll5vP6vhph96IVTLd3TZiacsUwtnNuQJn5Ob/afECZht/7
	 XIoULD3/cMtgQ==
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 9767E45278
	for <op-tee@lists.trustedfirmware.org>; Fri, 18 Dec 2026 11:04:13 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TTeGxBF3;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D98A34066D;
	Fri, 18 Dec 2026 11:04:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 956351F000D9;
	Fri, 18 Dec 2026 11:04:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591852;
	bh=109W+hnh/K+Uc+v3plvvRl1NxRgQZHRETkP3C7sRNnc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=TTeGxBF3Tl/Q1ZtcQapRYxAxn/IfqucuWsxAX311AhrisXGRqlI9KeYJ6ZGfUdmVA
	 Y6gmI56SxAYLrT9RcPt2V/DA58efDAMQGyTUpCAT7L1ZrAp1NOHgUU0PpfZSzKF6qd
	 bSp3NU6ec/zlXgthjl0CweHQrZCZDM9GSip6NnWyZrzS8bfn9PGPE9xNbxpndZNX9E
	 36LyGPMibnkxA2zaVpNVi80Auwjui1rJKIiAyq6AokZ8TJDLpckQOli6JGJ4znOnXC
	 XSkW293zpX3xltuG3Gf0MIRdwhK8mlqiD7WQyd3OdE503loGq+BkaquayLtDqyLu/X
	 HimamLzCUALvQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 5/9] dma-mapping: Introduce lendable-dma-pool
To: Vincent Donnefort <vdonnefort@google.com>
In-Reply-To: <20261210175209.224169-6-vdonnefort@google.com>
References: <20261210175209.224169-1-vdonnefort@google.com>
 <20261210175209.224169-6-vdonnefort@google.com>
Date: Fri, 18 Dec 2026 16:33:54 +0530
Message-Id: <179759183488.13118.5897968737301215369.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=901; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=4eJJtElWIAMRkN49ncJRlwtKMemcfJqA3PhLvLaQuFI=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVheXOnFEVjj638kiBbsrGAgm2X4cZzTuFAlPF7M1eX
 y8/tJ67o5SFQYyLQVZMkSX167dp24T+1YZaneCBmcPKBDKEgYtTACZiMIPhn1GFW7XYwgcWk/2X
 Ji3QmHwzb4ZVlSrvuu0vVh4+u2JvZwHD//z32QqJzT+d56wwnrzw3otFf9/1PauaeHd59YHTh1Y
 +EGQBAA==
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-5.78 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	BAYES_HAM(-2.78)[99.05%];
	SUSPICIOUS_RECIPS(1.50)[];
	DWL_DNSWL_LOW(-1.00)[kernel.org:dkim];
	MID_RHS_NOT_FQDN(0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	R_SPF_ALLOW(-0.20)[+ip4:172.234.252.31];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	MIME_GOOD(-0.10)[text/plain];
	ASN(0.00)[asn:63949, ipnet:172.234.224.0/19, country:SG];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_TWELVE(0.00)[25];
	TO_DN_SOME(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[172.234.252.31:from];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TAGGED_RCPT(0.00)[dt];
	NEURAL_HAM(-0.00)[-1.000];
	ALIAS_RESOLVED(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	DKIM_TRACE(0.00)[kernel.org:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 9767E45278
X-Spamd-Bar: -----
Message-ID-Hash: 7AH5E6C3KTYJQVHT5ZATKJEB574WQJ4S
X-Message-ID-Hash: 7AH5E6C3KTYJQVHT5ZATKJEB574WQJ4S
X-MailFrom: sumit.garg@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/7AH5E6C3KTYJQVHT5ZATKJEB574WQJ4S/>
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

> On arm64, when memory is lent to secure world (e.g. via Arm FF-A), fatal
> CPU speculative reads can still occur while it retains a cacheable
> direct mapping. Introduce the "lendable-dma-pool" reserved-memory CMA
> pool to force PTE-level mappings with MEMBLOCK_PTEMAP in a specific
> region instead of having to split the entire direct map to PTE-level.
> 
> Devices may use the pool via "memory-region" or "linux,cma-default":
> 
>   reserved-memory {
>       #address-cells = <0x2>;
>       #size-cells = <0x2>;
>       ranges;
> 
>       linux,cma {
>           compatible = "lendable-dma-pool";
>           reusable;
>           linux,cma-default;
>           size = <0x0 0x4000000>;
>       };
>   };
> 
> Signed-off-by: Vincent Donnefort <vdonnefort@google.com>

Acked-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
